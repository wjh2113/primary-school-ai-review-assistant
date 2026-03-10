// File: backend/src/main.ts
// Architect review: Add global validation, API prefix, unified exception filter, and graceful shutdown.
import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);
  await app.listen(3000);
}

bootstrap();
