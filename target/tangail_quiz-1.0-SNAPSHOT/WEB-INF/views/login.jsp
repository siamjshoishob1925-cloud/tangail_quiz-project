```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Sign In | Tangail Quiz</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

</head>


<body class="auth-page">

<div class="auth-layout">

    <!-- Left Visual -->
    <section class="auth-visual">

        <div class="auth-brand">
            <div class="brand-mark large">T</div>

            <div>
                <strong>Tangail Quiz</strong>
                <small>Knowledge • Culture • Heritage</small>
            </div>
        </div>


        <div class="auth-message">

            <span class="eyebrow light">
                DISCOVER TANGAIL
            </span>

            <h1>
                How well do you
                <span>know your home?</span>
            </h1>

            <p>
                Challenge yourself with questions inspired by
                Tangail's history, culture, geography and local identity.
            </p>

        </div>


        <div class="visual-stats">

            <div>
                <strong>01</strong>
                <span>Learn</span>
            </div>

            <div>
                <strong>02</strong>
                <span>Challenge</span>
            </div>

            <div>
                <strong>03</strong>
                <span>Improve</span>
            </div>

        </div>

    </section>


    <!-- Login -->
    <section class="auth-form-area">

        <div class="login-box">

            <span class="eyebrow">
                STUDENT PORTAL
            </span>

            <h2>Welcome back</h2>

            <p class="auth-subtitle">
                Sign in to continue your quiz journey.
            </p>


            <c:if test="${not empty error}">

                <div class="error-message">
                        ${error}
                </div>

            </c:if>


            <form
                    action="${pageContext.request.contextPath}/login"
                    method="POST"
                    class="modern-form"
            >

                <div class="input-group">

                    <label for="email">
                        Email address
                    </label>

                    <input
                            id="email"
                            type="email"
                            name="email"
                            required
                            placeholder="you@example.com"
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
                            placeholder="Enter your password"
                    >

                </div>


                <button type="submit"
                        class="auth-submit">

                    Sign In

                    <span>→</span>

                </button>

            </form>


            <div class="auth-divider">
                <span>New to Tangail Quiz?</span>
            </div>


            <a
                    href="${pageContext.request.contextPath}/register"
                    class="register-link"
            >
                Create Student Account
            </a>

        </div>

    </section>

</div>

</body>
</html>
```
