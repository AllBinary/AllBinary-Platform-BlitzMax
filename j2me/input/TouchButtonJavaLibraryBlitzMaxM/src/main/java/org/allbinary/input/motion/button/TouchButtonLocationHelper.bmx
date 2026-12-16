' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses CommonButtons DisplayInfoSingleton JMath StringMaker

Type TouchButtonLocationHelper Extends JObject
    Field totalColumns_TouchButtonLocationHelper:Int
    Field totalRows_TouchButtonLocationHelper:Int
    Field columnsRemainder_TouchButtonLocationHelper:Int
    Field rowsRemainder_TouchButtonLocationHelper:Int
    Field columnsRemainderHalf_TouchButtonLocationHelper:Int
    Field rowsRemainderHalf_TouchButtonLocationHelper:Int
    

    Method jinit_TouchButtonLocationHelper:TouchButtonLocationHelper()
        Local buttonSize:Int = CommonButtons_S.getInstance().STANDARD_BUTTON_SIZE
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        Self.totalColumns_TouchButtonLocationHelper = JMath_S.round(Float(displayInfo.getLastWidth()) / Float(buttonSize))
        Self.totalRows_TouchButtonLocationHelper = JMath_S.round(Float(displayInfo.getLastHeight()) / Float(buttonSize))
        Self.columnsRemainder_TouchButtonLocationHelper = displayInfo.getLastWidth() Mod JR.nzI(buttonSize)
        Self.columnsRemainderHalf_TouchButtonLocationHelper = (Self.columnsRemainder_TouchButtonLocationHelper Sar 1)
        Self.rowsRemainder_TouchButtonLocationHelper = displayInfo.getLastHeight() Mod JR.nzI(buttonSize)
        Self.rowsRemainderHalf_TouchButtonLocationHelper = (Self.rowsRemainder_TouchButtonLocationHelper Sar 1)
        Return Self
    End Method
    

    Method getTotalColumns:Int()
        Return Self.totalColumns_TouchButtonLocationHelper
    End Method
    

    Method getTotalRows:Int()
        Return Self.totalRows_TouchButtonLocationHelper
    End Method
    

    Method getColumnsRemainder:Int()
        Return Self.columnsRemainder_TouchButtonLocationHelper
    End Method
    

    Method getRowsRemainder:Int()
        Return Self.rowsRemainder_TouchButtonLocationHelper
    End Method
    

    Method getColumnsRemainderHalf:Int()
        Return Self.columnsRemainderHalf_TouchButtonLocationHelper
    End Method
    

    Method getRowsRemainderHalf:Int()
        Return Self.rowsRemainderHalf_TouchButtonLocationHelper
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("totalColumns: ")
        stringBuffer.appendint(Self.totalColumns_TouchButtonLocationHelper)
        stringBuffer.append(" totalRows: ")
        stringBuffer.appendint(Self.totalRows_TouchButtonLocationHelper)
        stringBuffer.append(" columnsRemainder: ")
        stringBuffer.appendint(Self.columnsRemainder_TouchButtonLocationHelper)
        stringBuffer.append(" rowsRemainder: ")
        stringBuffer.appendint(Self.rowsRemainder_TouchButtonLocationHelper)
        stringBuffer.append(" columnsRemainderHalf: ")
        stringBuffer.appendint(Self.columnsRemainderHalf_TouchButtonLocationHelper)
        stringBuffer.append(" rowsRemainderHalf: ")
        stringBuffer.appendint(Self.rowsRemainderHalf_TouchButtonLocationHelper)
        Return stringBuffer.toString()
    End Method
End Type

Type TouchButtonLocationHelper_S
    Global jinst:TouchButtonLocationHelper_S

    Function jc:TouchButtonLocationHelper_S()
        If jinst = Null Then
            jinst = New TouchButtonLocationHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

