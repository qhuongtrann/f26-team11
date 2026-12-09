package com.example.ErrandRunner.exception;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.ResponseStatus;

/** Thrown when user input is bad. The message is safe to show on the page. */
@ResponseStatus(HttpStatus.BAD_REQUEST) // REST callers get a 400 instead of a 500
public class InvalidRequestException extends RuntimeException {

    public InvalidRequestException(String message) {
        super(message);
    }
}
