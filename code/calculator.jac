def grader(score: int) ->str{
    if score >= 90{
        return "A";
    }
    elif score >= 80{
        return "B";
    }
    elif score >= 70{
        return "C";
    }
    elif score <=60{
        return "D";

    }
    else{
        return " Try Again!";
    
    }
}

with entry{
    test:list[int] = [95, 85, 75, 65, 55, 45, 35, 25];

    passing_score :list[int] =[score for score in test if  score >= 70];
    print("Passing Scores:", passing_score);

    curved_scores :list[int] = [score +5 for score in test];
    print("Curved Scores:", curved_scores);

    grades: list[str] = [grader(score) for score in test];
    print("Grades:", grades);

}