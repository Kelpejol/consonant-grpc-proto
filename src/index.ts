/**
 * @consonant/proto-relayer
 * 
 * Shared Protocol Buffer definitions for Consonant Relayer gRPC streaming.
 * 
 * This package contains:
 * - Service definitions (RelayerService)
 * - Message types (Command, Event, etc.)
 * - Common types (ClusterIdentity, HealthStatus, etc.)
 * 
 * Usage:
 * ```typescript
 * import { 
 *   RelayerServiceClient,
 *   ClientMessage,
 *   ServerMessage 
 * } from '@consonant/proto-relayer';
 * ```
 * 
 * @packageDocumentation
 */

// Re-export all generated types
export * from './generated/v1/common.js';
export * from './generated/v1/command.js';
export * from './generated/v1/event.js';
export * from './generated/v1/relayer.js';

// Re-export @grpc/grpc-js for convenience
export { 
  type ServiceDefinition,
  type ChannelCredentials,
  type Client,
  type ClientUnaryCall,
  type ClientReadableStream,
  type ClientWritableStream,
  type ClientDuplexStream,
  type ServiceError,
  type Metadata,
  type CallOptions,
  credentials,
  status,
  Metadata as GrpcMetadata
} from '@grpc/grpc-js';