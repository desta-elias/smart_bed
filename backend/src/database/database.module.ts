import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';

@Module({
  imports: [
    TypeOrmModule.forRoot({
      type: 'mysql',
      host: process.env.DB_HOST ?? 'localhost',
      port: parseInt(process.env.DB_PORT ?? '3306', 10),
      username: process.env.DB_USER ?? 'root',
      password: process.env.DB_PASS ?? 'root@123',
      database: process.env.DB_NAME ?? 'smart_bed',
      autoLoadEntities: true,
      synchronize: true, // ⚠️ keep only for dev, disable in prod
    }),
  ],
})
export class DatabaseModule {}
