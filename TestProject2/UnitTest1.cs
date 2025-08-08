namespace TestProject2;

public class UnitTest1
{
    [Fact]
    public void Test1()
    {
        Assert.Equal( 3, Foo.Add( 1, 2 ) );
    }
}