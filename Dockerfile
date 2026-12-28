FROM rust:1@sha256:6590ddf2e9f6a8a3a6e7d5af0f51f8c2634760e14a744ecbde8ab8023ad5fc0e AS builder

WORKDIR /app
COPY . /app

RUN cargo build --release

FROM gcr.io/distroless/cc-debian12@sha256:e5d81ddde149641e2a9ba55be4545bc125c67de07508b03ba4c22e6eb0ded5aa

COPY --from=builder /app/target/release/recipena /recipena

ENTRYPOINT ["/recipena"]
