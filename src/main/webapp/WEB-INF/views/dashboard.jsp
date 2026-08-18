```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard | Tangail Quiz</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<header class="topbar">
    <div class="brand">
        <div class="brand-mark">T</div>
        <div>
            <strong>Tangail Quiz</strong>
            <small>Knowledge • Culture • Heritage</small>
        </div>
    </div>

    <nav class="main-nav">
        <a href="${pageContext.request.contextPath}/dashboard" class="nav-link active">Dashboard</a>
        <a href="${pageContext.request.contextPath}/history" class="nav-link">My Attempts</a>
        <a href="${pageContext.request.contextPath}/logout" class="logout-link">Logout</a>
    </nav>
</header>

<main class="page-wrapper">

    <!-- Hero -->
    <section class="dashboard-hero">

        <div class="hero-content">
            <span class="eyebrow">YOUR LEARNING SPACE</span>

            <h1>
                Welcome back,
                <span>${sessionScope.user.name}</span>
            </h1>

            <p>
                Explore quizzes about Tangail's history, culture,
                landmarks, people and local knowledge.
            </p>

            <div class="hero-actions">
                <a href="#available-quizzes" class="primary-btn">
                    Explore Quizzes
                    <span>→</span>
                </a>

                <a href="${pageContext.request.contextPath}/history" class="secondary-btn">
                    View My Progress
                </a>
            </div>
        </div>

        <div class="hero-art">
            <div class="art-circle circle-one"></div>
            <div class="art-circle circle-two"></div>

            <div class="heritage-card">
                <div class="heritage-icon">🏛️</div>
                <strong>Tangail</strong>
                <span>Discover your district</span>
            </div>

            <div class="floating-card">
                <span>📚</span>
                <div>
                    <strong>Keep Learning</strong>
                    <small>Every question counts</small>
                </div>
            </div>
        </div>

    </section>


    <!-- Statistics -->
    <section class="dashboard-stats">

        <div class="metric-card">
            <div class="metric-icon blue">🏆</div>

            <div>
                <span class="metric-label">LAST SCORE</span>

                <c:choose>
                    <c:when test="${not empty lastAttempt}">
                        <h3>${lastAttempt.score}/${lastAttempt.totalQuestions}</h3>
                    </c:when>
                    <c:otherwise>
                        <h3>—</h3>
                    </c:otherwise>
                </c:choose>

                <small>
                    <c:choose>
                        <c:when test="${not empty lastAttempt}">
                            ${lastAttempt.quizTitle}
                        </c:when>
                        <c:otherwise>
                            No quiz attempted yet
                        </c:otherwise>
                    </c:choose>
                </small>
            </div>
        </div>


        <div class="metric-card">
            <div class="metric-icon green">%</div>

            <div>
                <span class="metric-label">LAST RESULT</span>

                <c:choose>
                    <c:when test="${not empty lastAttempt}">
                        <h3>${lastAttempt.percentage}%</h3>
                    </c:when>
                    <c:otherwise>
                        <h3>0%</h3>
                    </c:otherwise>
                </c:choose>

                <small>Latest quiz performance</small>
            </div>
        </div>


        <div class="metric-card">
            <div class="metric-icon orange">✓</div>

            <div>
                <span class="metric-label">ACCOUNT</span>
                <h3 class="active-status">Active</h3>
                <small>Student account</small>
            </div>
        </div>

    </section>


    <!-- Quiz Section -->
    <section id="available-quizzes" class="quiz-section">

        <div class="section-heading">
            <div>
                <span class="eyebrow">LEARNING LIBRARY</span>
                <h2>Choose a Quiz</h2>
            </div>

            <p>Test what you know and discover something new.</p>
        </div>


        <c:choose>

            <c:when test="${empty quizzes}">

                <div class="empty-state">
                    <div class="empty-icon">📭</div>
                    <h3>No quizzes available</h3>
                    <p>
                        There are no quizzes available at the moment.
                        Please come back later.
                    </p>
                </div>

            </c:when>


            <c:otherwise>

                <div class="quiz-grid">

                    <c:forEach var="quiz" items="${quizzes}">

                        <article class="quiz-card">

                            <div class="quiz-card-top">
                                <span class="quiz-number">QUIZ</span>
                                <span class="quiz-arrow">↗</span>
                            </div>

                            <div class="quiz-symbol">?</div>

                            <h3>${quiz.title}</h3>

                            <p>
                                    ${quiz.description}
                            </p>

                            <div class="quiz-meta">
                                <span>⏱ ${quiz.timeLimitMinutes} min</span>
                                <span>📝 Questions</span>
                            </div>

                            <a
                                    href="${pageContext.request.contextPath}/start-quiz?quizId=${quiz.id}"
                                    class="quiz-start"
                            >
                                Start Challenge
                                <span>→</span>
                            </a>

                        </article>

                    </c:forEach>

                </div>

            </c:otherwise>

        </c:choose>

    </section>

</main>

<footer class="site-footer">
    <strong>Tangail Quiz</strong>
    <span>Learn your roots. Challenge your mind.</span>
</footer>

</body>
</html>
```
