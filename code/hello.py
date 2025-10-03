class Person:
    def __init__(self,name):
        self.name=name
        self.friends=[]

    def add_friend(self,friend):
        self.friends.append(friend)
        friend.friends.append(self)

    def check_friend(self,friend):
        return friend in self.friends

# Create people and relationships
alice = Person("Alice")
bob = Person("Bob")
charlie = Person("Charlie")

# Establish relationships
alice.add_friend(bob)
bob.add_friend(alice)  # This is redundant but necessary in Python
bob.add_friend(charlie)
charlie.add_friend(bob)  # Again, redundant but necessary
checkfriend = alice.check_friend(bob)