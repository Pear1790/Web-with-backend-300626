import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { User } from '../models/USER.model';

@Injectable({
  providedIn: 'root'
})
export class UserService {
  // วิ่งผ่าน Vite Proxy ไปยังพอร์ต 5000 ของ C# API อัตโนมัติ
  private apiUrl = '/api/User'; 

  constructor(private http: HttpClient) {}

  getAll(): Observable<User[]> {
    return this.http.get<User[]>(this.apiUrl);
  }

    getById(id: number): Observable<User> {
      return this.http.get<User>(`${this.apiUrl}/${id}`);
    }


  create(user: Partial<User>): Observable<any> {
    return this.http.post(this.apiUrl, user);
  }

  
  

 delete(id: number): Observable<void> {
    return this.http.delete<void>(`${this.apiUrl}/${id}`);
  }
}