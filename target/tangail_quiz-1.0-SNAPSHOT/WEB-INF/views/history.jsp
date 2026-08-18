```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Attempts | Tangail Quiz</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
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

        <a href="${pageContext.request.contextPath}/dashboard"
           class="nav-link">
            Dashboard
        </a>

        <a href="${pageContext.request.contextPath}/history"
           class="nav-link active">
            My Attempts
        </a>

        <a href="${pageContext.request.contextPath}/logout"
           class="logout-link">
            Logout
        </a>

    </nav>

</header>


<main class="page-wrapper history-page">

    <section class="page-heading">

        <div>
            <span class="eyebrow">PERFORMANCE CENTER</span>

            <h1>My Quiz History</h1>

            <p>
                Review your previous challenges and track your progress.
            </p>
        </div>

        <a href="${pageContext.request.contextPath}/dashboard"
           class="primary-btn">
            Take New Quiz →
        </a>

    </section>


    <section class="history-panel">

        <c:choose>

            <c:when test="${empty attempts}">

                <div class="empty-state">

                    <div class="empty-icon">📊</div>

                    <h3>Your history is empty</h3>

                    <p>
                        Complete your first quiz and your results
                        will appear here.
                    </p>

                    <a href="${pageContext.request.contextPath}/dashboard"
                       class="primary-btn">
                        Start Your First Quiz
                    </a>

                </div>

            </c:when>


            <c:otherwise>

                <div class="table-wrapper">

                    <table class="modern-table">

                        <thead>

                        <tr>
                            <th>Quiz</th>
                            <th>Score</th>
                            <th>Result</th>
                            <th>Time</th>
                            <th>Date</th>
                            <th></th>
                        </tr>

                        </thead>

                        <tbody>

                        <c:forEach var="att" items="${attempts}">

                            <tr>

                                <td>
                                    <div class="quiz-name-cell">
                                        <div class="mini-quiz-icon">Q</div>

                                        <strong>
                                                ${att.quizTitle}
                                        </strong>
                                    </div>
                                </td>


                                <td>
                                    <strong>
                                            ${att.score}/${att.totalQuestions}
                                    </strong>
                                </td>


                                <td>

                                    <span class="result-badge
                                        ${att.percentage < 50 ? 'result-low' : 'result-good'}">

                                        ${att.percentage}%

                                    </span>

                                </td>


                                <td>
                                        ${att.formattedTimeTaken}
                                </td>


                                <td class="date-cell">
                                        ${att.submittedAt}
                                </td>


                                <td class="table-action">

                                    <a
                                            href="${pageContext.request.contextPath}/result?attemptId=${att.id}"
                                            class="view-btn">
                                        View
                                    </a>

                                </td>

                            </tr>

                        </c:forEach>

                        </tbody>

                    </table>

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
