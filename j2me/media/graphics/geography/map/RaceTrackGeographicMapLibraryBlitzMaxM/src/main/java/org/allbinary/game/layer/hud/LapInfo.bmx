' Generated Code Do Not Modify
' package org.allbinary.game.layer.hud
' juses StringMaker

Type LapInfo Extends JObject
    Field numberOfLaps_LapInfo:Int
    Field totalLaps_LapInfo:Int
    

    Method jinit_LapInfo:LapInfo(totalLaps:Int)
        Self.totalLaps_LapInfo = totalLaps
        Self.numberOfLaps_LapInfo = 1
        Return Self
    End Method
    

    Method add()
        Self.numberOfLaps_LapInfo :+ 1
    End Method
    

    Method getCurrentLap:Int()
        Return Self.numberOfLaps_LapInfo
    End Method
    

    Method getTotalLaps:Int()
        Return Self.totalLaps_LapInfo
    End Method
    

    Method isDone:Int()
        If Self.numberOfLaps_LapInfo >= Self.totalLaps_LapInfo Then
            Return True
        End If
        Return False
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("isDone: ")
        stringBuffer.appendboolean(Self.isDone())
        stringBuffer.append(" CurrentLap: ")
        stringBuffer.appendint(Self.getCurrentLap())
        stringBuffer.append(" Total Laps: ")
        stringBuffer.appendint(Self.getTotalLaps())
        Return stringBuffer.toString()
    End Method
End Type

Type LapInfo_S
    Global jinst:LapInfo_S
    Field NULL_LAP_INFO:LapInfo

    Function jc:LapInfo_S()
        If jinst = Null Then
            jinst = New LapInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_LAP_INFO = New LapInfo.jinit_LapInfo(-1)
    End Method
End Type

