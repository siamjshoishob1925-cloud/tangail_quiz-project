```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Quiz Result | Tangail Quiz</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

</head>


<body class="result-page">


<header class="simple-header">

    <div class="brand">

        <div class="brand-mark">T</div>

        <div>
            <strong>Tangail Quiz</strong>
            <small>Results Center</small>
        </div>

    </div>

</header>


<main class="result-wrapper">

    <section class="result-hero">

        <div class="result-icon">
            ✓
        </div>

        <span class="eyebrow">
            QUIZ COMPLETED
        </span>

        <h1>Great job, ${attempt.studentName}!</h1>

        <p>
            Here's a summary of your latest challenge.
        </p>

    </section>


    <section class="result-score-card">

        <div class="score-main">

            <span>Your Score</span>

            <strong>
                ${attempt.score}
                <small>/ ${attempt.totalQuestions}</small>
            </strong>

            <div class="percentage">
                ${attempt.percentage}%
            </div>

        </div>


        <div class="result-details">

            <div>
                <span>Correct</span>
                <strong class="success-text">
                    ${attempt.correctAnswers}
                </strong>
            </div>

            <div>
                <span>Wrong</span>
                <strong class="danger-text">
                    ${attempt.wrongAnswers}
                </strong>
            </div>

            <div>
                <span>Unanswered</span>
                <strong class="warning-text">
                    ${attempt.unanswered}
                </strong>
            </div>

        </div>

    </section>


    <section class="result-info-grid">

        <div class="info-box">

            <span>TIME TAKEN</span>

            <strong>
                ${attempt.formattedTimeTaken}
            </strong>

        </div>


        <div class="info-box">

            <span>SUBMITTED</span>

            <strong>
                ${attempt.submittedAt}
            </strong>

        </div>

    </section>


    <div class="result-actions">

        <a
                href="${pageContext.request.contextPath}/dashboard"
                class="primary-btn"
        >
            Back to Dashboard
            <span>→</span>
        </a>

        <a
                href="${pageContext.request.contextPath}/history"
                class="secondary-btn"
        >
            View History
        </a>

    </div>

</main>

</body>
</html>
```
