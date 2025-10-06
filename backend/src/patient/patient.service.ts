import {
  Injectable,
  NotFoundException,
  ForbiddenException,
} from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Patient } from './entities/patient.entity';
import { CreatePatientDto } from './dto/create-patient.dto';
import { UpdatePatientDto } from './dto/update-patient.dto';

@Injectable()
export class PatientsService {
  constructor(
    @InjectRepository(Patient)
    private patientsRepository: Repository<Patient>,
  ) {}

  async create(userId: number, createDto: CreatePatientDto): Promise<Patient> {
    const patient = this.patientsRepository.create({
      ...createDto,
      user: { id: userId },
    });
    return this.patientsRepository.save(patient);
  }

  async findAll(userId: number): Promise<Patient[]> {
    return this.patientsRepository.find({ where: { user: { id: userId } } });
  }

  async findOne(id: string, userId: number): Promise<Patient> {
    const patient = await this.patientsRepository.findOne({
      where: { id, user: { id: userId } },
    });
    if (!patient) throw new NotFoundException('Patient not found');
    return patient;
  }

  async update(
    id: string,
    dto: UpdatePatientDto,
    userId: number,
  ): Promise<Patient> {
    const patient = await this.patientsRepository.findOne({
      where: { id },
      relations: ['user'],
    });
    if (!patient) throw new NotFoundException('Patient not found');
    if (patient.user && patient.user.id !== userId)
      throw new ForbiddenException();
    await this.patientsRepository.update(id, dto);
    return this.findOne(id, userId);
  }

  async remove(id: string, userId: number): Promise<void> {
    const patient = await this.patientsRepository.findOne({
      where: { id },
      relations: ['user'],
    });
    if (!patient) throw new NotFoundException('Patient not found');
    if (patient.user && patient.user.id !== userId)
      throw new ForbiddenException();
    await this.patientsRepository.delete(id);
  }
}
