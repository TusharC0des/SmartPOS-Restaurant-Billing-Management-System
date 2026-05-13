package com.util;

import jakarta.servlet.http.Part;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

public class FileUploadUtil {
    private static final long MAX_FILE_SIZE = 5 * 1024 * 1024; // 5MB
    private static final String[] ALLOWED_EXTENSIONS = {".jpg", ".jpeg", ".png", ".webp"};

    public static String uploadFile(Part filePart, String uploadPath) throws IOException {
        if (filePart.getSize() > MAX_FILE_SIZE) {
            throw new IOException("File size exceeds 5MB limit");
        }

        String fileName = extractFileName(filePart);
        if (!isValidFileType(fileName)) {
            throw new IOException("Invalid file type. Only JPG, PNG, WebP allowed");
        }

        String uniqueFileName = System.currentTimeMillis() + "_" + fileName;
        Path filePath = Paths.get(uploadPath, uniqueFileName);

        // Create directory if it doesn't exist
        Files.createDirectories(filePath.getParent());

        try (InputStream input = filePart.getInputStream()) {
            Files.copy(input, filePath);
        }

        return uniqueFileName;
    }

    public static String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        for (String content : contentDisp.split(";")) {
            if (content.trim().startsWith("filename")) {
                return content.substring(content.indexOf('=') + 2, content.length() - 1);
            }
        }
        return null;
    }

    public static boolean isValidFileType(String fileName) {
        if (fileName == null) return false;
        for (String ext : ALLOWED_EXTENSIONS) {
            if (fileName.toLowerCase().endsWith(ext)) {
                return true;
            }
        }
        return false;
    }
}
