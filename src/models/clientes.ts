import { UUID, CreationDate } from '../types/common.js'

class ClienteModel {
    id: UUID
    name: string
    phone: string
    type: string
    state: string
    creationDate: CreationDate
    
    constructor(
        id: UUID,
        name: string,
        phone: string,
        type: string,
        state: string,
        creationDate: CreationDate
    ) {
        this.id = id
        this.name = name
        this.phone = phone
        this.type = type
        this.state = state
        this.creationDate = creationDate
    }
}