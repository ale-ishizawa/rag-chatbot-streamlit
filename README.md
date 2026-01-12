# 🤖 RAG Chatbot - Chat with PDF Documents

An intelligent chatbot based on RAG (Retrieval-Augmented Generation) that allows you to chat with your PDF documents using OpenAI language models.

## 📋 Description

This project implements a chat system that uses the RAG technique to answer questions based on the content of PDF documents. The system:

- Processes and indexes PDF documents using embeddings
- Stores vectors in a persistent Chroma database
- Allows natural language queries about document content
- Maintains conversation history for continuous context
- Supports multiple OpenAI GPT models

## ✨ Features

- 📄 Upload multiple PDF files
- 🔍 Semantic search in document content
- 💬 Intuitive chat interface with history
- 🧠 Support for various GPT models (3.5-turbo, 4, 4-turbo, 4o-mini, 4o)
- 💾 Persistent vector storage
- 📊 Markdown formatted responses

## 🚀 Technologies Used

- **Streamlit** - Interactive web interface
- **LangChain** - Framework for LLM applications
- **OpenAI** - Language models and embeddings
- **Chroma** - Vector database
- **PyPDF** - PDF document processing
- **Python-Decouple** - Environment variable management

## 📦 Installation

### Prerequisites

- Python 3.8 or higher
- OpenAI account with API key
- pip (Python package manager)

### Installation Steps

1. **Clone the repository**

```bash
git clone <your-repository-url>
cd 07-rag_chatbot
```

2. **Create a virtual environment (recommended)**

```bash
# Windows
python -m venv venv
venv\Scripts\activate

# Linux/Mac
python3 -m venv venv
source venv/bin/activate
```

3. **Install dependencies**

```bash
pip install -r requirements.txt
```

4. **Configure environment variables**

Create a `.env` file in the project root (copy from `.env.example`):

```bash
# Windows
copy .env.example .env

# Linux/Mac
cp .env.example .env
```

Edit the `.env` file and add your OpenAI key:

```
OPENAI_API_KEY=your-api-key-here
```

> ⚠️ **Important**: Never share your API key publicly or commit it to Git!

## 🎯 How to Use

1. **Start the application**

```bash
streamlit run app.py
```

2. **Access the interface**

   - The browser will open automatically at `http://localhost:8501`
   - If it doesn't open, access this address manually

3. **Upload documents**

   - Use the sidebar to upload PDF files
   - Wait for document processing
   - Documents will be indexed and stored in the vector database

4. **Chat with your documents**

   - Type your questions in the chat field
   - The system will search for relevant information in the documents
   - Receive contextualized responses in Markdown format

5. **Select the model**
   - Use the sidebar to choose the desired GPT model
   - More advanced models (GPT-4) provide more accurate responses

## 📁 Project Structure

```
07-rag_chatbot/
├── app.py                  # Main application
├── requirements.txt        # Project dependencies
├── .env                    # Environment variables (do not version!)
├── .env.example           # Example environment variables
├── .gitignore             # Files to be ignored by Git
├── README.md              # This file
└── db/                    # Vector database (automatically created)
    ├── chroma.sqlite3
    └── [index files]
```

## 🔧 Advanced Configuration

### Adjusting Chunking Parameters

In the `app.py` file, you can modify the text splitting parameters:

```python
text_splitter = RecursiveCharacterTextSplitter(
    chunk_size=1000,      # Size of each chunk
    chunk_overlap=400,    # Overlap between chunks
)
```

### Customizing the Prompt

Modify the `system_prompt` in the `ask_question()` function to change the chatbot behavior:

```python
system_prompt = '''
    Your custom prompt here...
    Context: {context}
'''
```

## 🛠️ Troubleshooting

### Error: "OpenAI API Key not found"

- Verify that the `.env` file exists in the project root
- Confirm that the key is in the correct format: `OPENAI_API_KEY=sk-...`

### Error processing PDF

- Make sure the PDF file is not corrupted
- Some password-protected PDFs may not work

### Database does not persist

- Check if the `db/` folder has write permissions
- On some systems, it may be necessary to run with elevated permissions

## 📝 License

This project is open source and available for educational and portfolio use.

## 👨‍💻 Author

Developed as part of an AI and Machine Learning portfolio project.

## 🤝 Contributions

Suggestions and improvements are welcome! Feel free to open issues or pull requests.

## 📧 Contact

For questions or suggestions about this project, contact through GitHub.

---

⭐ If this project was useful, consider giving it a star on the repository!
