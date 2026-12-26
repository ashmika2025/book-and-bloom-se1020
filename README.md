# Book & Bloom

An online bookstore built by a six-person SLIIT team for SE1020. Visitors can browse books by category, search the catalogue and sign in to manage their accounts.

[Live demo](https://book-and-bloom-se1020-production.up.railway.app/) · [Desktop and mobile screenshots](https://ashmika2025.github.io/book-and-bloom-se1020/) · [Project guide and team roles](https://github.com/ashmika2025/book-and-bloom-se1020/tree/master/Book-and-Bloom)

## My contribution

I worked on customer account management in `UserService.java`. The service uses a shared repository interface so the team can switch between text files and MySQL without changing the account logic.

## Explore the demo

1. Open the [catalogue](https://book-and-bloom-se1020-production.up.railway.app/catalog) and search for a book by title or author.
2. Open [customer sign-in](https://book-and-bloom-se1020-production.up.railway.app/login) to see the account form. No account is needed to browse the catalogue.

Use sample data only. The hosted demo may take a moment to start, and records can reset.

## Code and deployment

The application lives in [Book-and-Bloom/](https://github.com/ashmika2025/book-and-bloom-se1020/tree/master/Book-and-Bloom). It uses Java, Spring Boot and JSP. The root Dockerfile packages the hosted demo. The screenshots are available separately on GitHub Pages.
