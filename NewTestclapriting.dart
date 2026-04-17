
void searchPlayer(Set<String> players, String name) {
  try {
    if (name.trim().isEmpty) {
      throw ArgumentError('Player name cannot be empty.');
    }

    if (players.isEmpty) {
      print('The team roster is empty.');
      return;
    }

    if (players.contains(name)) {
      print('The player $name is on the roster.');
    } else {
      print('The player $name is not on the roster.');
    }
  } catch (e) {
    print('Error in searchPlayer: $e');
  }
}

MapEntry<String, int>? getTopScorer(Map<String, int> goals) {
  try {
    if (goals.isEmpty) {
      return null;
    }

    for (var entry in goals.entries) {
      if (entry.value < 0) {
        throw ArgumentError(
          'Invalid goals value for ${entry.key}: goals cannot be negative.',
        );
      }
    }

    String topPlayer = '';
    int maxGoals = -1;

    goals.forEach((player, goalCount) {
      if (goalCount > maxGoals) {
        maxGoals = goalCount;
        topPlayer = player;
      }
    });

    return MapEntry(topPlayer, maxGoals);
  } catch (e) {
    print('Error in getTopScorer: $e');
    return null;
  }
}

void displayPlayerInfo({
  required String name,
  required int goals,
  String team = 'Unknown',
}) {
  try {
    if (name.trim().isEmpty) {
      throw ArgumentError('Player name cannot be empty.');
    }

    if (goals < 0) {
      throw ArgumentError('Goals cannot be negative.');
    }

    print('=== Player Info ===');
    print('Name: $name');
    print('Team: $team');
    print('Number of goals: $goals');
  } catch (e) {
    print('Error in displayPlayerInfo: $e');
  }
}

int calculateTotalGoals(Map<String, int> goals) {
  try {
    if (goals.isEmpty) {
      return 0;
    }

    for (var goalCount in goals.values) {
      if (goalCount < 0) {
        throw ArgumentError('Goals cannot be negative.');
      }
    }

    return goals.values.reduce((sum, item) => sum + item);
  } catch (e) {
    print('Error in calculateTotalGoals: $e');
    return 0;
  }
}

bool hasPlayerExceededGoals(Map<String, int> goals, int target) {
  try {
    if (target < 0) {
      throw ArgumentError('Target cannot be negative.');
    }

    for (var goalCount in goals.values) {
      if (goalCount < 0) {
        throw ArgumentError('Goals cannot be negative.');
      }
    }

    return goals.values.any((goalCount) => goalCount > target);
  } catch (e) {
    print('Error in hasPlayerExceededGoals: $e');
    return false;
  }
}

bool allPlayersHaveMinimumGoals(Map<String, int> goals, int minimum) {
  try {
    if (minimum < 0) {
      throw ArgumentError('Minimum cannot be negative.');
    }

    if (goals.isEmpty) {
      return false;
    }

    for (var goalCount in goals.values) {
      if (goalCount < 0) {
        throw ArgumentError('Goals cannot be negative.');
      }
    }

    return goals.values.every((goalCount) => goalCount >= minimum);
  } catch (e) {
    print('Error in allPlayersHaveMinimumGoals: $e');
    return false;
  }
}

double calculateAverage(Map<String, int> goals) {
  try {
    if (goals.isEmpty) {
      throw StateError('Cannot calculate average for an empty goals map.');
    }

    for (var goalCount in goals.values) {
      if (goalCount < 0) {
        throw ArgumentError('Goals cannot be negative.');
      }
    }

    int sumGoals() {
      return goals.values.reduce((sum, item) => sum + item);
    }

    int countGoals() {
      return goals.length;
    }

    return sumGoals() / countGoals();
  } catch (e) {
    print('Error in calculateAverage: $e');
    return 0.0;
  }
}

void main() {
  try {
    Set<String> players = {'Salah', 'Benzema', 'Son', 'Mane', 'Kane'};

    print('The players are:');
    players.forEach((player) => print(player));

    Map<String, int> goals = {
      'Salah': 23,
      'Benzema': 18,
      'Son': 15,
      'Mane': 12,
      'Kane': 9,
    };

    print('\nThe goals are:');
    goals.forEach((player, goal) => print('$player : $goal'));

    print('\nSearch results:');
    searchPlayer(players, 'Son');
    searchPlayer(players, 'Messi');

    print('\nTop scorer:');
    var topScorer = getTopScorer(goals);
    if (topScorer != null) {
      print(
        'The top scorer is ${topScorer.key} with ${topScorer.value} goals.',
      );
    } else {
      print('No top scorer found.');
    }

    print('\nPlayer information:');
    displayPlayerInfo(name: 'Salah', goals: 23, team: 'Liverpool');

    print('\nStatistics:');
    print('The total goals are ${calculateTotalGoals(goals)}');

    print(
      'Is there a player who has exceeded 20 goals? '
          '${hasPlayerExceededGoals(goals, 20) ? "Yes" : "No"}',
    );

    print(
      'Do all players have at least 10 goals? '
          '${allPlayersHaveMinimumGoals(goals, 10) ? "Yes" : "No"}',
    );

    print(
      'Do all players have at least 5 goals? '
          '${allPlayersHaveMinimumGoals(goals, 5) ? "Yes" : "No"}',
    );

    print('The average goals are ${calculateAverage(goals)}');
  } catch (e) {
    print('Unexpected error in main: $e');
  }
}