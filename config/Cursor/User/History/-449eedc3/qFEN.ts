import { ApiProperty } from '@nestjs/swagger';
import { IsEnum, IsNotEmpty, IsOptional, IsString } from 'class-validator';
import type { File as MulterFile } from 'multer';
import { Datasource } from 'src/models/datasource';
import {
  DatasourceTrainingErrorCodes,
  DatasourceTrainingExternalErrorCodes,
  DatasourceTrainingInternalErrorCodes,
} from 'src/models/datasourceTraining';

export class StartInitialTrainingDto {
  @IsNotEmpty({ message: 'Datasource id cannot be empty.' })
  @ApiProperty({ example: '66d0bcd166ee8ca6c50f7bac', description: 'The ID of the Datasource created' })
  datasource: Datasource;
}

export class StartDescriptionTrainingDto {
  @IsNotEmpty({ message: 'Datasource id cannot be empty.' })
  @ApiProperty({ example: '66d0bcd166ee8ca6c50f7bac', description: 'The ID of the Datasource created' })
  datasource: Datasource;

  @IsNotEmpty()
  @ApiProperty({ description: 'The file uploaded to train the Datasource' })
  trainingFile: Express.Multer.File;
}

export class StartQuestionsAndAnswersTrainingDto {
  @IsNotEmpty({ message: 'Datasource id cannot be empty.' })
  @ApiProperty({ example: '66d0bcd166ee8ca6c50f7bac', description: 'The ID of the Datasource created' })
  datasource: Datasource;

  @IsNotEmpty()
  @ApiProperty({ description: 'The file uploaded to train the Datasource' })
  trainingFile: Express.Multer.File;
}

export class UpdateDatasourceTrainingStatusDto {
  @IsNotEmpty({ message: 'Training id cannot be empty.' })
  @IsString({ message: 'Invalid training id.' })
  @ApiProperty({ example: '66d0bcd166ee8ca6c50f7bac', description: 'The ID of the Training' })
  trainingId: string;

  @IsNotEmpty({ message: 'Status cannot be empty.' })
  @IsEnum(['PENDING', 'IN_PROGRESS', 'COMPLETED', 'FAILED'], { message: 'Invalid status.' })
  @ApiProperty({ example: 'COMPLETED', description: 'The status of the Training' })
  status: string;

  @IsOptional()
  @IsEnum(
    [...Object.values(DatasourceTrainingInternalErrorCodes), ...Object.values(DatasourceTrainingExternalErrorCodes)],
    { message: 'Invalid error code.' },
  )
  @ApiProperty({
    example: 'INVALID_FILE',
    enum: [
      ...Object.values(DatasourceTrainingInternalErrorCodes),
      ...Object.values(DatasourceTrainingExternalErrorCodes),
    ],
    description: 'The error code if the training failed',
  })
  errorCode?: DatasourceTrainingErrorCodes;

  @IsOptional()
  @ApiProperty({
    example: [{
      promptTokens: 100,
      completionTokens: 200,
      totalTokens: 300,
      modelName: 'gpt-3.5-turbo',
    },
    {
      promptTokens: 100,
      completionTokens: 200,
      totalTokens: 300,
      modelName: 'gpt-3.5-turbo',
    }
  ],
    description: 'The token usage information for the response.',
  
    })
  usage_tokens?: {
    promptTokens: number;
    completionTokens: number;
    totalTokens: number;
    modelName: string;
  }[]

  @IsOptional()
  @ApiProperty({
    example: [{
      tableName: 'table1',
      tableStatus: 'COMPLETED',
    },
    {
      tableName: 'table2',
      tableStatus: 'FAILED',
    }
  ],
    description: 'The tables trained with their status.',
  })

  tablesTrained?: {
    tableName: string;
    tableStatus: string;
  }[]

}

export class DeleteDatasourceTrainingStatusDto {
  @IsNotEmpty({ message: 'Training id cannot be empty.' })
  @IsString({ message: 'Invalid training id.' })
  @ApiProperty({ example: '66d0bcd166ee8ca6c50f7bac', description: 'The ID of the Training' })
  trainingId: string;

  @IsNotEmpty({ message: 'Datasource id cannot be empty.' })
  @IsString({ message: 'Invalid datasource id.' })
  @ApiProperty({ example: '66d0bcd166ee8ca6c50f7bac', description: 'The ID of the Datasource' })
  datasourceId: string;
}
