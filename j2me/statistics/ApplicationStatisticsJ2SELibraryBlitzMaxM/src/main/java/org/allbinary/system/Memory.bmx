' Generated Code Do Not Modify
' package org.allbinary.system
' juses StringMaker Runtime

Type Memory Extends JObject

    Method jinit_Memory:Memory()
        Return Self
    End Method
End Type

Type Memory_S
    Global jinst:Memory_S

    Function jc:Memory_S()
        If jinst = Null Then
            jinst = New Memory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInfo:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Memory: Free: ")
        stringBuffer.appendlong(Runtime_S.getRuntime().freeMemory())
        stringBuffer.append(" Max: ")
        stringBuffer.appendlong(Runtime_S.getRuntime().maxMemory())
        stringBuffer.append(" Total: ")
        stringBuffer.appendlong(Runtime_S.getRuntime().totalMemory())
        Return stringBuffer.toString()
    End Function
End Type

