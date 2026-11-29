' Generated Code Do Not Modify
' package org.allbinary.canvas
' juses BaseGameStatistics RuntimeException

Type GameStatisticsFactory Extends BaseGameStatistics

    Method jinit_GameStatisticsFactory:GameStatisticsFactory()
        Self.jinit_BaseGameStatistics()
        Return Self
    End Method
    

    Method add(string__l:String)
    End Method
    

    Method toString:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type GameStatisticsFactory_S
    Global jinst:GameStatisticsFactory_S
    Field instance:GameStatisticsFactory

    Function jc:GameStatisticsFactory_S()
        If jinst = Null Then
            jinst = New GameStatisticsFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameStatisticsFactory.jinit_GameStatisticsFactory()
    End Method
    

    Function getInstance:GameStatisticsFactory()
        Return GameStatisticsFactory_S.jc().instance
    End Function
End Type

