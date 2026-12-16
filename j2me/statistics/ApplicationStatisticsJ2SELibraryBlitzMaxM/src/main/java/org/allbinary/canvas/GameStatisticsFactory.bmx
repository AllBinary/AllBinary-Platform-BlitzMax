' Generated Code Do Not Modify
' package org.allbinary.canvas
' juses BaseGameStatistics StringMaker

Type GameStatisticsFactory Extends BaseGameStatistics
    Field stringBuffer_GameStatisticsFactory_t:StringMaker

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameStatisticsFactory()
        Self.stringBuffer_GameStatisticsFactory_t = New StringMaker.jinit_StringMaker()
    End Method

    Method jinit_GameStatisticsFactory:GameStatisticsFactory()
        Self.jinit_BaseGameStatistics()
        Self.jfields_GameStatisticsFactory()
        Return Self
    End Method
    

    Method add(string__l:String)
        If Self.stringBuffer_GameStatisticsFactory_t.length() > 12000 Then
            Self.stringBuffer_GameStatisticsFactory_t.delete_(0, Self.stringBuffer_GameStatisticsFactory_t.length())
            Self.stringBuffer_GameStatisticsFactory_t.append("Old Stats Cleared")
        End If
        Self.stringBuffer_GameStatisticsFactory_t.append(string__l)
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append(Super.toString()).append(Self.stringBuffer_GameStatisticsFactory_t.toString()).toString()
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

