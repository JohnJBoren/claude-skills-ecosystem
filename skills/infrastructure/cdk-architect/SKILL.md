---
name: cdk-architect
description: AWS CDK infrastructure patterns, constructs, and best practices for TypeScript and Python
version: 1.0.0
category: infrastructure
---

# AWS CDK Architect

## When to Use

- Creating AWS infrastructure as code
- Building reusable CDK constructs
- Setting up multi-stack applications
- Implementing CI/CD pipelines for infrastructure
- Testing infrastructure with assertions

## Installation

```bash
# TypeScript
npm install aws-cdk-lib constructs
npm install -D aws-cdk typescript ts-node

# Python
pip install aws-cdk-lib constructs
```

## Core Patterns

### Basic Stack (TypeScript)

```typescript
import * as cdk from 'aws-cdk-lib'
import { Construct } from 'constructs'
import * as lambda from 'aws-cdk-lib/aws-lambda'
import * as apigateway from 'aws-cdk-lib/aws-apigateway'

export class MyStack extends cdk.Stack {
  constructor(scope: Construct, id: string, props?: cdk.StackProps) {
    super(scope, id, props)

    const fn = new lambda.Function(this, 'Handler', {
      runtime: lambda.Runtime.NODEJS_20_X,
      handler: 'index.handler',
      code: lambda.Code.fromAsset('lambda'),
    })

    new apigateway.LambdaRestApi(this, 'Api', {
      handler: fn,
    })
  }
}
```

### App Entry Point

```typescript
// bin/app.ts
import * as cdk from 'aws-cdk-lib'
import { MyStack } from '../lib/my-stack'

const app = new cdk.App()

new MyStack(app, 'MyStack-Dev', {
  env: { account: '123456789', region: 'us-east-1' },
})

new MyStack(app, 'MyStack-Prod', {
  env: { account: '987654321', region: 'us-east-1' },
})
```

### Construct Hierarchy (L1 → L2 → L3)

```typescript
// L1: CloudFormation resources (escape hatch)
new cdk.CfnResource(this, 'RawResource', {
  type: 'AWS::S3::Bucket',
  properties: { BucketName: 'my-bucket' }
})

// L2: AWS Construct Library (recommended)
new s3.Bucket(this, 'Bucket', {
  versioned: true,
  encryption: s3.BucketEncryption.S3_MANAGED,
})

// L3: Patterns (high-level abstractions)
new patterns.ApplicationLoadBalancedFargateService(this, 'Service', {
  taskImageOptions: {
    image: ecs.ContainerImage.fromRegistry('nginx'),
  },
})
```

### Cross-Stack References

```typescript
// Stack A: Export
export class NetworkStack extends cdk.Stack {
  public readonly vpc: ec2.Vpc

  constructor(scope: Construct, id: string) {
    super(scope, id)
    this.vpc = new ec2.Vpc(this, 'Vpc')
  }
}

// Stack B: Import
export class AppStack extends cdk.Stack {
  constructor(scope: Construct, id: string, props: { vpc: ec2.Vpc }) {
    super(scope, id)
    new lambda.Function(this, 'Fn', {
      vpc: props.vpc,
      // ...
    })
  }
}

// App: Wire together
const network = new NetworkStack(app, 'Network')
new AppStack(app, 'App', { vpc: network.vpc })
```

### Custom Constructs

```typescript
import { Construct } from 'constructs'

export interface SecureBucketProps {
  bucketName?: string
}

export class SecureBucket extends Construct {
  public readonly bucket: s3.Bucket

  constructor(scope: Construct, id: string, props: SecureBucketProps = {}) {
    super(scope, id)

    this.bucket = new s3.Bucket(this, 'Bucket', {
      bucketName: props.bucketName,
      encryption: s3.BucketEncryption.S3_MANAGED,
      blockPublicAccess: s3.BlockPublicAccess.BLOCK_ALL,
      enforceSSL: true,
      versioned: true,
    })
  }
}
```

## CDK Commands

| Command | Purpose |
|---------|---------|
| `cdk init` | Create new CDK project |
| `cdk synth` | Generate CloudFormation template |
| `cdk diff` | Compare with deployed stack |
| `cdk deploy` | Deploy stack to AWS |
| `cdk destroy` | Delete stack |
| `cdk bootstrap` | Prepare account for CDK |

## Testing with Assertions

```typescript
import * as cdk from 'aws-cdk-lib'
import { Template, Match } from 'aws-cdk-lib/assertions'
import { MyStack } from '../lib/my-stack'

describe('MyStack', () => {
  test('Lambda function created', () => {
    const app = new cdk.App()
    const stack = new MyStack(app, 'TestStack')
    const template = Template.fromStack(stack)

    template.hasResourceProperties('AWS::Lambda::Function', {
      Runtime: 'nodejs20.x',
      Handler: 'index.handler',
    })
  })

  test('API Gateway exists', () => {
    const template = Template.fromStack(stack)
    template.resourceCountIs('AWS::ApiGateway::RestApi', 1)
  })
})
```

## Quick Reference

| Pattern | When to Use |
|---------|-------------|
| Single Stack | Simple apps, dev environments |
| Multi-Stack | Separate lifecycle, cross-account |
| Custom Construct | Reusable patterns, L3 abstractions |
| Aspects | Cross-cutting concerns (tags, compliance) |

## Environment Configuration

```typescript
// cdk.json context
{
  "context": {
    "dev": { "account": "123", "region": "us-east-1" },
    "prod": { "account": "456", "region": "us-west-2" }
  }
}

// Access in code
const env = app.node.tryGetContext('dev')
```

## Common Pitfalls

- Always run `cdk bootstrap` before first deploy
- Use `cdk diff` before deploying to review changes
- Don't hardcode account IDs - use context or SSM
- Use `RemovalPolicy.RETAIN` for stateful resources in prod
- Cross-stack references create implicit dependencies
- Stack names must be unique within account/region

## Security Best Practices

```typescript
// Least privilege IAM
fn.addToRolePolicy(new iam.PolicyStatement({
  effect: iam.Effect.ALLOW,
  actions: ['s3:GetObject'],
  resources: [bucket.arnForObjects('*')],
}))

// Secrets Manager for sensitive data
const secret = secretsmanager.Secret.fromSecretNameV2(
  this, 'Secret', 'my-secret'
)
fn.addEnvironment('SECRET_ARN', secret.secretArn)
secret.grantRead(fn)
```

## Related Skills

- `terraform-infra` - Alternative IaC approach
- `docker-compose` - Container orchestration
- `ci-cd` - Deployment pipelines
