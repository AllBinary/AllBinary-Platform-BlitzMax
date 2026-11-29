' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses Runnable DisplayInfoSingleton Thread Exception

Type GameRunnable Extends JObject Implements Runnable
    Field WAIT:Int
    Field FAST:Int
    Field waitInMillis:Long

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameRunnable()
        Self.WAIT = 240
        Self.FAST = 60
        Self.waitInMillis = Long(Self.WAIT)
    End Method
    

    Method jinit_GameRunnable:GameRunnable()
        Self.jfields_GameRunnable()
        Return Self
    End Method
    

    Method run()
        DisplayInfoSingleton_S.getInstance().process()
    End Method
    

    Method processLoopSleep()
        Thread_S.sleep(Self.waitInMillis)
    End Method
End Type

Type GameRunnable_S
    Global jinst:GameRunnable_S

    Function jc:GameRunnable_S()
        If jinst = Null Then
            jinst = New GameRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

