```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Create Account | Tangail Quiz</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

</head>


<body class="auth-page">

<div class="register-layout">

    <div class="register-decoration">

        <div class="brand-mark large">T</div>

        <span class="eyebrow light">
            TANGAIL QUIZ
        </span>

        <h1>
            Start your
            <span>knowledge journey.</span>
        </h1>

        <p>
            Create an account and challenge yourself
            with quizzes built around Tangail.
        </p>

        <div class="decoration-circle"></div>
        <div class="decoration-circle second"></div>

    </div>


    <div class="register-form-area">

        <div class="register-box">

            <span class="eyebrow">
                CREATE ACCOUNT
            </span>

            <h2>Join Tangail Quiz</h2>

            <p class="auth-subtitle">
                Enter your details to create your student account.
            </p>


            <c:if test="${not empty error}">

                <div class="error-message">
                        ${error}
                </div>

            </c:if>


            <form
                    action="${pageContext.request.contextPath}/register"
                    method="POST"
                    class="modern-form"
            >

                <div class="input-group">

                    <label for="name">
                        Full name
                    </label>

                    <input
                            id="name"
                            type="text"
                            name="name"
                            required
                            placeholder="Enter your full name"
                    >

                </div>


                <div class="input-group">

                    <label for="email">
                        Email address
                    </label>

                    <input
                            id="email"
                            type="email"
                            name="email"
                            required
                            placeholder="student@example.com"
                    >

                </div>


                <div class="input-group">

                    <label for="password">
                        Password
                    </label>

                    <input
                            id="password"
                            type="password"
                            name="password"
                            required
                            placeholder="Create a password"
                    >

                </div>


                <button type="submit"
                        class="auth-submit">

                    Create Account

                    <span>→</span>

                </button>

            </form>


            <p class="existing-account">

                Already have an account?

                <a href="${pageContext.request.contextPath}/login">
                    Sign in
                </a>

            </p>

        </div>

    </div>

</div>

</body>
</html>
```
