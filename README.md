# Generative-AI Based System for Inferential Learning and Adaptive Cognitive Assessment in Middle School Children

A comprehensive educational platform designed for middle school students (Classes 6-7) following the NCERT syllabus, featuring adaptive learning, multiple question types, AI-powered recommendations, and multi-language support.

## 🚀 Features

### Core Assessment Features
- **Chapter-wise Assessments**: Organized by NCERT syllabus for Classes 6-7 (Math, Science, Social Science)
- **Multiple Question Types**: MCQ, Fill-in-blank, and Short-answer questions
- **Adaptive Learning System**: Intelligent difficulty adjustment based on student performance
- **Practice & Revision Modes**: Unlimited attempts with instant feedback and solutions
- **AI-Powered Recommendations**: Personalized learning suggestions based on incorrect answers

### Advanced Features
- **Multi-language Support**: Hindi, Telugu, Tamil with intelligent translation
- **AI Chatbot**: Context-aware student assistance and explanations
- **Comprehensive Analytics**: Chapter-wise and topic-level performance tracking
- **Teacher Dashboard**: Chapter management, question upload, and student analytics
- **Real-time Progress Tracking**: Topic mastery levels and learning insights

## 🏗️ Architecture

### Backend (Node.js + Express + MongoDB)
```
server/
├── src/
│   ├── models/           # Database schemas
│   ├── routes/           # API endpoints
│   ├── services/         # Business logic
│   ├── middlewares/      # Authentication & validation
│   ├── utils/           # Utilities and helpers
│   └── scripts/         # Database seeding
├── tests/               # Comprehensive test suite
└── docs/               # API documentation
```

### Key Models
- **Chapter**: NCERT chapter structure with topics
- **Topic**: Individual topics with difficulty tracking
- **Question**: Multi-type questions with validation
- **AssessmentSession**: Session management for different modes
- **TopicPerformance**: Adaptive difficulty tracking
- **Recommendation**: AI-generated learning suggestions

## 🛠️ Installation & Setup

### Prerequisites
- Node.js (v16+)
- MongoDB (v5+)
- npm or yarn

### Installation
```bash
# Clone the repository
git clone <repository-url>
cd generative-ai-cognitive-assessment

# Install dependencies
cd server
npm install

# Set up environment variables
cp .env.example .env
# Edit .env with your configuration

# Start MongoDB
mongod

# Run database migrations and seeding
npm run seed:ncert

# Start the development server
npm run dev
```

### Environment Variables
```env
NODE_ENV=development
PORT=3000
MONGODB_URI=mongodb://localhost:27017/assessment_system
JWT_SECRET=your-jwt-secret
OPENAI_API_KEY=your-openai-api-key
```

## 📚 API Documentation

### Authentication
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login
- `POST /api/auth/logout` - User logout

### Chapter Management
- `GET /api/chapters` - List chapters with filters
- `POST /api/chapters` - Create new chapter
- `GET /api/chapters/:id` - Get chapter details
- `PUT /api/chapters/:id` - Update chapter
- `DELETE /api/chapters/:id` - Delete chapter

### Question Management
- `GET /api/questions` - List questions with filters
- `POST /api/questions` - Create new question
- `GET /api/questions/:id` - Get question details
- `POST /api/questions/:id/validate-answer` - Validate answer

### Assessment Modes
- `POST /api/assessments/start` - Start assessment
- `POST /api/assessments/:id/answer` - Submit answer
- `POST /api/practice/start` - Start practice session
- `POST /api/revision/start` - Start revision session

### AI Features
- `POST /api/chatbot/ask` - Ask AI assistant
- `POST /api/recommendations/generate` - Generate recommendations
- `POST /api/translation/translate` - Translate content

### Analytics
- `GET /api/analytics/chapters` - Chapter performance analytics
- `GET /api/analytics/students` - Student performance analytics
- `GET /api/analytics/topics` - Topic-wise analytics

## 🧪 Testing

### Run Tests
```bash
# Run all tests
npm test

# Run tests in watch mode
npm run test:watch

# Run tests with coverage
npm run test:coverage
```

### Test Coverage
- **Unit Tests**: Service functions and utilities
- **Integration Tests**: API endpoints and database interactions
- **Performance Tests**: Load testing and optimization
- **Coverage Target**: 70%+ across all modules

## 🎯 Key Features Deep Dive

### 1. Adaptive Learning System
The system tracks student performance at the topic level and adjusts question difficulty dynamically:

```javascript
// Example: Difficulty adjustment based on performance
if (consecutiveFailures >= 3) {
  difficulty = Math.max(0.1, difficulty - 0.2);
} else if (consecutiveSuccesses >= 3) {
  difficulty = Math.min(1.0, difficulty + 0.1);
}
```

### 2. Multi-language Support
Intelligent translation with caching for performance:

```javascript
// Example: Translate question to Hindi
const translatedQuestion = await translationService.translateQuestion(
  question, 
  'hi'
);
```

### 3. Question Types
Support for three question types with appropriate validation:

- **MCQ**: Multiple choice with single correct answer
- **Fill-in-blank**: Text input with fuzzy matching
- **Short-answer**: Descriptive answers with keyword matching

### 4. AI-Powered Features
- **Recommendation Engine**: Analyzes incorrect answers and suggests learning resources
- **AI Chatbot**: Context-aware assistance for navigation and explanations
- **Translation Service**: Real-time content translation with caching

## 📊 Analytics & Reporting

### Teacher Analytics
- Chapter completion rates
- Student performance trends
- Topic difficulty analysis
- Question effectiveness metrics

### Student Analytics
- Personal progress tracking
- Weak topic identification
- Learning recommendations
- Performance comparisons

## 🔧 Configuration

### Database Configuration
```javascript
// MongoDB connection with proper indexing
mongoose.connect(process.env.MONGODB_URI, {
  useNewUrlParser: true,
  useUnifiedTopology: true
});
```

### API Rate Limiting
```javascript
// Rate limiting for API endpoints
const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100 // limit each IP to 100 requests per windowMs
});
```

## 🚀 Deployment

### Production Setup
```bash
# Install production dependencies
npm install --production

# Build the application
npm run build

# Start the production server
npm start
```

### Docker Deployment
```dockerfile
FROM node:16-alpine
WORKDIR /app
COPY package*.json ./
RUN npm install --production
COPY . .
EXPOSE 3000
CMD ["npm", "start"]
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- NCERT for the educational framework
- OpenAI for AI capabilities
- MongoDB for database support
- Express.js for the web framework

## 📞 Support

For support and questions:
- Email: support@assessment-system.com
- Documentation: [API Docs](http://localhost:3000/api-docs)
- Issues: [GitHub Issues](https://github.com/your-repo/issues)

## 🔮 Future Enhancements

- [ ] Mobile app development
- [ ] Offline support
- [ ] Advanced AI features
- [ ] Gamification elements
- [ ] Parent dashboard
- [ ] Integration with school management systems

---

**Built with ❤️ for educational excellence**
