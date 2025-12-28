# Patrones de Código — Ejemplo Genérico

Este archivo sirve como ejemplo de cómo organizar patrones de código reutilizables que el generador aplicará en el proyecto.

## Principios

- Incluir ejemplos de código representativos de la tecnología (clases, funciones, componentes, servicios).
- Mostrar convenciones de nombres, estructura y organización.
- Mantener los ejemplos concisos pero completos.
- Evitar archivos de configuración o soporte (package.json, README, etc.).

## Patrón: Modelo/Entidad

```typescript
// models/User.ts
export interface User {
  id: string;
  name: string;
  email: string;
  createdAt: Date;
}

export class UserModel {
  constructor(private data: User) {}
  
  get fullInfo(): string {
    return `${this.data.name} (${this.data.email})`;
  }
}
```

## Patrón: Servicio/Repository

```typescript
// services/UserService.ts
import { User } from '../models/User';

export class UserService {
  async findById(id: string): Promise<User | null> {
    // Implementation here
    return null;
  }
  
  async create(data: Omit<User, 'id' | 'createdAt'>): Promise<User> {
    // Implementation here
    return {} as User;
  }
}
```

## Patrón: Controller/Handler

```typescript
// controllers/UserController.ts
import { UserService } from '../services/UserService';

export class UserController {
  constructor(private userService: UserService) {}
  
  async getUser(id: string): Promise<Response> {
    const user = await this.userService.findById(id);
    if (!user) {
      return { status: 404, data: { error: 'User not found' } };
    }
    return { status: 200, data: user };
  }
}
```

## Observaciones

- Adapta estos patrones a la tecnología específica (framework, lenguaje).
- Sigue las convenciones definidas en `specs/architecture/conventions.md`.
- Incluye 3–5 patrones por tecnología que representen los casos más comunes del proyecto.
