public interface IRobotService
{
    Robot BuildRobot(RobotType type, List<Part> parts);
}

public interface ICarService
{
    Car BuildCar(CarType type, List<Part> parts);
}

public interface IPartsService
{
    List<Part> GetParts(RobotType type);
    List<Part> GetParts(CarType type);
}

public class Factory
{
    private readonly IRobotService _robotService;
    private readonly IPartsService _partsService;
    private readonly ICarService _carService;
    
    public Factory(IRobotService robotService, IPartsService partsService, ICarService carService)
    {
        _robotService = robotService ?? throw new ArgumentNullException(nameof(robotService));
        _partsService = partsService ?? throw new ArgumentNullException(nameof(partsService));
        _carService = carService ?? throw new ArgumentNullException(nameof(carService));
    }

    public Robot BuildRobot(RobotType robotType)
    {
        try
        {
            var parts = _partsService.GetParts(robotType);
            return _robotService.BuildRobot(robotType, parts);
        }
        catch (Exception ex)
        {
            // Log the exception
            Console.WriteLine($"Error building robot: {ex.Message}");
            return null;
        }
    }

    public Car BuildCar(CarType carType)
    {
        try
        {
            var parts = _partsService.GetParts(carType);
            return _carService.BuildCar(carType, parts);
        }
        catch (Exception ex)
        {
            // Log the exception
            Console.WriteLine($"Error building car: {ex.Message}");
            return null;
        }
    }
}

public enum RobotType
{
    RoboticDog,
    RoboticCat,
    RoboticDrone,
    RoboticCar
}

public enum CarType
{
    Toyota,
    Ford,
    Opel,
    Honda
}