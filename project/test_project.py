from project import calculate_perfect_values
from project import write_current_round_values
from project import get_player_power
from project import get_player_height
import pytest
from project import ManualAsk
def test_calculation_of_perfects():
    assert calculate_perfect_values(1500, 15) == [52, 250, 3.5]

def test_round_writing():
    assert write_current_round_values(-25, 4500, 5) ==  f"Your target is 4500 meters from you.\nWindspeed is -25 meters per second.\nYour remaining amount of shells is 5.\n"

def test_player_power_validation():
    with pytest.raises(ManualAsk):
        get_player_power("manual")
    with pytest.raises(ValueError):
        get_player_power("cs50")
    with pytest.raises(ValueError):
        get_player_power("5.2")
    assert get_player_power("5") == 5

def test_player_height_validation():
    with pytest.raises(ManualAsk):
        get_player_height("manual")
    with pytest.raises(ValueError):
        get_player_height("cs50")
    with pytest.raises(ValueError):
        get_player_height("5.2")
    assert get_player_height("5") == 5
