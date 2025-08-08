namespace TestProject1;

public class UnitTest1
{
    [Test]
    public async Task Test1()
    {
        await Assert.That( Foo.Add( 1, 2 ) ).IsEqualTo( 3 );
    }
}