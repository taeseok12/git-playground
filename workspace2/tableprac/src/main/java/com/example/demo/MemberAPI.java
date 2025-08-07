package com.example.demo;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api")
public class MemberAPI {

    @Autowired
    MemberJPA memberJpa;

    // 입력 (
    @PostMapping("/members")
    public ResponseEntity<Member> createMember(@RequestBody Member member) {
        return ResponseEntity.ok(memberJpa.save(member));
    }

    // 전체 출력 
    @GetMapping("/members")
    public List<Member> getAllMembers() {
        return memberJpa.findAll();
    }

    // 선택 출력 
    @GetMapping("/members/{id}")
    public ResponseEntity<Member> getMemberById(@PathVariable Integer id) {
        Optional<Member> member = memberJpa.findById(id);
        return member.map(ResponseEntity::ok)
                     .orElse(ResponseEntity.notFound().build());
    }
    /*
    //  수정 
    @PutMapping("/members/{id}")
    public ResponseEntity<Member> updateMember(@PathVariable Integer id, @RequestBody Member updatedMember) {
        return memberJpa.findById(id).map(member -> {
            member.setUsername(updatedMember.getUsername());
            member.setEmail(updatedMember.getEmail());
            member.setPassword(updatedMember.getPassword());
            member.setRole(updatedMember.getRole());
            return ResponseEntity.ok(memberJpa.save(member));
        }).orElse(ResponseEntity.notFound().build());
    }

    // 삭제 
    @DeleteMapping("/members/{id}")
    public ResponseEntity<Void> deleteMember(@PathVariable Integer id) {
        if (memberJpa.existsById(id)) {
            memberJpa.deleteById(id);
            return ResponseEntity.noContent().build();
        } else {
            return ResponseEntity.notFound().build();
        }
    }
    */
}
