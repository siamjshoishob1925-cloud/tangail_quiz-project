```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>${quiz.title} | Tangail Quiz</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

</head>


<body class="quiz-page">


<header class="quiz-header">

    <div class="brand">

        <div class="brand-mark">T</div>

        <div>
            <strong>Tangail Quiz</strong>
            <small>Challenge Mode</small>
        </div>

    </div>


    <div class="quiz-student">
        <span>Playing as</span>
        <strong>${sessionScope.user.name}</strong>
    </div>

</header>


<main class="quiz-wrapper">


    <div class="quiz-intro">

        <div>

            <span class="eyebrow">
                CURRENT CHALLENGE
            </span>

            <h1>${quiz.title}</h1>

            <p>
                Select the best answer for every question.
            </p>

        </div>


        <div id="timerBox" class="quiz-timer">

            <span class="timer-icon">⏱</span>

            <div>
                <small>TIME REMAINING</small>
                <strong id="timer">--:--</strong>
            </div>

        </div>

    </div>


    <form
            id="quizForm"
            action="${pageContext.request.contextPath}/submit-quiz"
            method="POST"
    >

        <input type="hidden"
               name="quizId"
               value="${quiz.id}">


        <div class="question-list">

            <c:forEach
                    var="q"
                    items="${quiz.questions}"
                    varStatus="status"
            >

                <article class="quiz-question">

                    <div class="question-number">
                            ${String.format("%02d", status.index + 1)}
                    </div>


                    <div class="question-body">

                        <div class="question-meta">

                            <span>
                                QUESTION ${status.index + 1}
                            </span>

                            <span class="question-category">
                                    ${q.category}
                            </span>

                        </div>


                        <h2>
                                ${q.questionText}
                        </h2>


                        <div class="answer-options">

                            <c:forEach
                                    var="opt"
                                    items="${q.options}"
                            >

                                <label class="answer-option">

                                    <input
                                            type="radio"
                                            name="q_${q.id}"
                                            value="${opt.id}"
                                    >

                                    <span class="answer-letter"></span>

                                    <span class="answer-text">
                                            ${opt.optionText}
                                    </span>

                                </label>

                            </c:forEach>

                        </div>

                    </div>

                </article>

            </c:forEach>

        </div>


        <div class="submit-area">

            <div>
                <strong>Finished?</strong>
                <span>Review your answers before submitting.</span>
            </div>

            <button
                    type="submit"
                    class="submit-quiz-btn"
            >
                Submit Quiz
                <span>→</span>
            </button>

        </div>

    </form>

</main>


<script>
    const TIME_LIMIT_MINUTES = ${quiz.timeLimitMinutes};
</script>

<script src="${pageContext.request.contextPath}/js/quiz.js"></script>

</body>
</html>
```
