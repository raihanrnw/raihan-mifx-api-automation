package test; // This matches your folder name

import com.intuit.karate.junit5.Karate;

class UsersTest {

    @Karate.Test
    Karate testUsers() {
        return Karate.run("user").relativeTo(getClass());
    }
}