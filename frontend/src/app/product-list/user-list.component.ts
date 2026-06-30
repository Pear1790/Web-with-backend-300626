import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { User } from '../models/USER.model';
import { UserService } from '../services/User.service';

@Component({
  selector: 'app-user-list',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './user-list.component.html',
  styleUrls: ['./user-list.component.css']
})
export class UserListComponent implements OnInit {
  users: User[] = [];
  errorMessage = '';

  newUser: Partial<User> = { full_name: '', email: '', password: '' };

  constructor(private userService: UserService) {}

  ngOnInit(): void {
    this.loadUsers();
  }

  loadUsers(): void {
    this.userService.getAll().subscribe({
      next: (data) => (this.users = data),
      error: (err) => (this.errorMessage = 'ไม่สามารถโหลดข้อมูลผู้ใช้งานได้: ' + err.message)
    });
  }

  addUser(): void {
    if (!this.newUser.full_name || !this.newUser.email) return;

    this.userService.create(this.newUser).subscribe({
      next: () => {
        this.newUser = { full_name: '', email: '', password: '' };
        this.loadUsers();
      },
      error: (err) => (this.errorMessage = 'เพิ่มผู้ใช้งานไม่สำเร็จ: ' + err.message)
    });
  }

  deleteUser(id: number): void {
    this.userService.delete(id).subscribe({
      next: () => this.loadUsers(),
      error: (err) => (this.errorMessage = 'ลบผู้ใช้งานไม่สำเร็จ: ' + err.message)
    });
  }
}