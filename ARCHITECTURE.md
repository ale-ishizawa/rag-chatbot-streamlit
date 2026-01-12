# RAG Chatbot Architecture

This document explains the technical architecture of the RAG Chatbot system.

## System Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                         RAG Chatbot System                       │
└─────────────────────────────────────────────────────────────────┘

┌──────────────┐      ┌──────────────┐      ┌──────────────┐
│   User       │─────▶│  Streamlit   │◀────▶│   OpenAI     │
│  Interface   │      │     UI       │      │     API      │
└──────────────┘      └──────┬───────┘      └──────────────┘
                             │
                      ┌──────▼───────┐
                      │  LangChain   │
                      │   Framework  │
                      └──────┬───────┘
                             │
                      ┌──────▼───────┐
                      │   ChromaDB   │
                      │ Vector Store │
                      └──────────────┘
```

## Component Details

### 1. User Interface (Streamlit)

**Purpose**: Provide an intuitive web interface for document upload and chat

**Features**:

- PDF file upload widget
- Chat interface with message history
- Model selection dropdown
- Real-time feedback (spinners, success messages)

**Files**: `app.py` (lines 130-229)

### 2. Document Processing Pipeline

```
PDF Upload → Temp File → PyPDFLoader → Document Chunks → Embeddings → Vector Store
```

**Step-by-step**:

1. **Upload**: User uploads PDF through Streamlit
2. **Temporary Storage**: File saved temporarily to disk
3. **Loading**: PyPDFLoader extracts text content
4. **Chunking**: RecursiveCharacterTextSplitter divides text
   - Chunk size: 1000 characters
   - Overlap: 400 characters
5. **Embedding**: OpenAIEmbeddings converts chunks to vectors
6. **Storage**: ChromaDB stores vectors with metadata

**Files**: `app.py` (`process_pdf`, `add_to_vector_store`)

### 3. RAG Query Pipeline

```
User Query → Vector Search → Context Retrieval → LLM Prompt → Response
```

**Step-by-step**:

1. **Query**: User asks a question
2. **Embedding**: Query converted to vector
3. **Search**: Similarity search in ChromaDB
4. **Retrieval**: Top-K relevant chunks retrieved
5. **Prompt Construction**: System prompt + history + context + query
6. **Generation**: LLM generates response based on context
7. **Display**: Response shown in chat interface

**Files**: `app.py` (`ask_question`)

## Data Flow Diagram

### Document Indexing Flow

```
┌─────────────┐
│ PDF File    │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│ PyPDFLoader │ ─── Extract text content
└──────┬──────┘
       │
       ▼
┌─────────────┐
│Text Splitter│ ─── Split into chunks (1000 chars, 400 overlap)
└──────┬──────┘
       │
       ▼
┌─────────────┐
│  Embeddings │ ─── Convert text to vectors (OpenAI)
└──────┬──────┘
       │
       ▼
┌─────────────┐
│  ChromaDB   │ ─── Store vectors + metadata
└─────────────┘
```

### Query Processing Flow

```
┌─────────────┐
│ User Query  │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│  Embeddings │ ─── Convert query to vector
└──────┬──────┘
       │
       ▼
┌─────────────┐
│  ChromaDB   │ ─── Similarity search
└──────┬──────┘
       │
       ▼
┌─────────────┐
│  Retriever  │ ─── Get top-K relevant chunks
└──────┬──────┘
       │
       ▼
┌─────────────┐
│Prompt Build │ ─── System + Context + History + Query
└──────┬──────┘
       │
       ▼
┌─────────────┐
│  GPT Model  │ ─── Generate response
└──────┬──────┘
       │
       ▼
┌─────────────┐
│  Response   │
└─────────────┘
```

## Technology Stack

### Core Technologies

- **Python 3.8+**: Programming language
- **Streamlit**: Web framework for UI
- **LangChain**: Framework for LLM applications
- **OpenAI API**: Language models and embeddings
- **ChromaDB**: Vector database

### Key Libraries

```
streamlit          → Web UI framework
langchain          → LLM orchestration
langchain-openai   → OpenAI integration
langchain-chroma   → ChromaDB integration
pypdf              → PDF processing
python-decouple    → Environment variables
chromadb           → Vector storage
```

## Key Design Decisions

### 1. Chunking Strategy

**Choice**: RecursiveCharacterTextSplitter

- **Chunk size**: 1000 characters
- **Overlap**: 400 characters

**Rationale**:

- 1000 chars balances context vs. precision
- 400 char overlap prevents information loss at boundaries
- Recursive splitting respects natural text boundaries

**Alternative**: Could use semantic chunking for better context

### 2. Vector Store

**Choice**: ChromaDB with persistent storage

**Rationale**:

- Lightweight and easy to set up
- Persistent storage across sessions
- Good for small to medium datasets
- No external dependencies

**Alternative**: Pinecone/Weaviate for production scale

### 3. Embedding Model

**Choice**: OpenAI's text-embedding-ada-002

**Rationale**:

- High quality embeddings
- Good balance of performance and cost
- Well-integrated with OpenAI models

**Alternative**: Open-source models (sentence-transformers) for cost savings

### 4. Retrieval Strategy

**Choice**: Simple similarity search

**Rationale**:

- Straightforward and effective
- Low latency
- Good for most use cases

**Enhancement Options**:

- MMR (Maximum Marginal Relevance) for diversity
- Ensemble retrievers for multiple strategies
- Re-ranking for improved relevance

## Prompt Engineering

### System Prompt Structure

```python
system_prompt = '''
    Use o contexto para responder as perguntas.
    Se não encontrar uma resposta no contexto,
    explique que não há informações disponíveis.
    Responda em formato de markdown e com visualizações
    elaboradas e interativas.
    Contexto: {context}
'''
```

**Key Components**:

1. **Instruction**: Use context to answer
2. **Fallback**: Admit when answer not found
3. **Format**: Markdown for better presentation
4. **Context Injection**: Retrieved chunks inserted here

### Conversation History

Messages stored in Streamlit session state:

- Maintains context across turns
- Allows follow-up questions
- Improves conversational experience

## Performance Considerations

### Latency Sources

1. **Embedding generation**: ~0.5-1s per query
2. **Vector search**: <0.1s (local database)
3. **LLM generation**: 2-5s depending on model
4. **Total**: ~3-6s per query

### Optimization Opportunities

- Cache embeddings for common queries
- Use faster models (gpt-3.5-turbo) for speed
- Implement async processing
- Add response streaming

### Scalability Considerations

**Current Design**: Good for single user, moderate documents

**For Scale**:

- Move to cloud vector store (Pinecone, Weaviate)
- Add Redis for caching
- Implement queue system for batch processing
- Use async/await for concurrent requests
- Add load balancing for multiple users

## Security Architecture

### API Key Management

```
.env file → python-decouple → os.environ → OpenAI SDK
```

**Protection Layers**:

1. Environment variables (not hardcoded)
2. .gitignore prevents version control
3. .env.example provides template

### Data Privacy

- Documents processed locally
- Vectors stored locally (ChromaDB)
- Only embeddings sent to OpenAI
- Temporary files cleaned up immediately

## Error Handling

### Implemented

- File upload validation (PDF only)
- Temporary file cleanup
- Environment variable checking

### Future Enhancements

- Retry logic for API failures
- Better error messages
- Graceful degradation
- Input validation and sanitization

## Extension Points

### Easy to Add

1. **New document types**: Add loaders (DOCX, TXT, MD)
2. **Different models**: Extend model list
3. **Custom prompts**: Modify system_prompt
4. **Export features**: Save conversation history

### Requires Refactoring

1. **Authentication**: Add user management
2. **Document management**: Track and delete docs
3. **Multi-user support**: Separate vector stores
4. **Analytics**: Add usage tracking

## Code Structure

```
app.py
├── Imports & Configuration
├── Constants (PERSIST_DIRECTORY)
├── Helper Functions
│   ├── process_pdf()          # Document processing
│   ├── load_existing_vector_store()
│   ├── add_to_vector_store()
│   └── ask_question()         # RAG query
└── Main Application
    ├── Vector store loading
    ├── Streamlit config
    ├── Sidebar (upload & model selection)
    └── Chat interface (query & response)
```

## Testing Strategy

### Manual Testing Checklist

- [ ] PDF upload works
- [ ] Multiple PDFs can be uploaded
- [ ] Questions get relevant answers
- [ ] Conversation history maintained
- [ ] Different models work
- [ ] Error cases handled

### Potential Unit Tests

```python
def test_process_pdf():
    # Test PDF processing

def test_vector_store_persistence():
    # Test data persists between sessions

def test_rag_query():
    # Test query response quality
```

## Monitoring & Observability

### Current State

- Console output for debugging
- Streamlit spinners for user feedback

### Production Recommendations

- Add logging (Python logging module)
- Track API usage and costs
- Monitor response times
- Log error rates
- User analytics (queries per session)

## Cost Considerations

### OpenAI API Costs

- **Embeddings**: ~$0.0001 per 1K tokens
- **GPT-3.5-turbo**: ~$0.002 per 1K tokens
- **GPT-4**: ~$0.03 per 1K tokens

### Estimated Costs

- 10-page PDF: ~$0.01 to embed
- 100 queries: ~$0.20-$3 depending on model
- **Recommendation**: Start with GPT-3.5-turbo

## Future Roadmap

### Phase 1: Enhancements

- [ ] Add document management UI
- [ ] Export conversation feature
- [ ] Custom prompt templates
- [ ] Response citations

### Phase 2: Advanced Features

- [ ] Multi-modal support (images)
- [ ] Collaborative features
- [ ] Advanced search filters
- [ ] Performance analytics

### Phase 3: Production

- [ ] User authentication
- [ ] Cloud deployment
- [ ] Monitoring & logging
- [ ] CI/CD pipeline

---

## Conclusion

This architecture provides a solid foundation for a RAG-based chatbot while remaining simple enough to understand and extend. The modular design makes it easy to swap components and scale as needed.

For questions about specific implementation details, refer to the inline code comments in `app.py`.
