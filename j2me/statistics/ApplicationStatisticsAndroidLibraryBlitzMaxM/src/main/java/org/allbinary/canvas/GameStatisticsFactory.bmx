' Generated Code Do Not Modify
' package org.allbinary.canvas
' juses AndroidGameStatistics StringMaker

Type GameStatisticsFactory Extends AndroidGameStatistics
    Field stringBuffer_GameStatisticsFactory:StringMaker

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameStatisticsFactory()
        Self.stringBuffer_GameStatisticsFactory = New StringMaker.jinit_StringMaker()
    End Method

    Method jinit_GameStatisticsFactory:GameStatisticsFactory()
        Self.jinit_AndroidGameStatistics()
        Self.jfields_GameStatisticsFactory()
        Return Self
    End Method
    

    Method add(string__l:String)
        If Self.stringBuffer_GameStatisticsFactory.length() > 12000 Then
            Self.stringBuffer_GameStatisticsFactory.delete_(0, Self.stringBuffer_GameStatisticsFactory.length())
            Self.stringBuffer_GameStatisticsFactory.append("Old Stats Cleared")
        End If
        Self.stringBuffer_GameStatisticsFactory.append(string__l)
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append(Super.toString()).append(Self.stringBuffer_GameStatisticsFactory.toString()).toString()
    End Method
End Type

Type GameStatisticsFactory_S
    Global jinst:GameStatisticsFactory_S
    Field SINGLETON:AndroidGameStatistics

    Function jc:GameStatisticsFactory_S()
        If jinst = Null Then
            jinst = New GameStatisticsFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New GameStatisticsFactory.jinit_GameStatisticsFactory()
    End Method
    

    Function getInstance:AndroidGameStatistics()
        Return GameStatisticsFactory_S.jc().SINGLETON
    End Function
End Type

