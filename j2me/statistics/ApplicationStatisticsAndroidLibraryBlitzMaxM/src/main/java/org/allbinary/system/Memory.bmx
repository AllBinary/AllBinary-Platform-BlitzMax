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
        Local maxUtilizedMemoryAvailable:Long = Runtime_S.getRuntime().maxMemory()
        Local memoryUsed:Long = Runtime_S.getRuntime().totalMemory()
        stringBuffer.append("APK Memory: Available: ")
        stringBuffer.appendlong(maxUtilizedMemoryAvailable)
        stringBuffer.append("/")
        stringBuffer.appendlong(Runtime_S.getRuntime().maxMemory())
        stringBuffer.append(" Used: ")
        stringBuffer.appendlong(memoryUsed)
        stringBuffer.append(" Free: ")
        stringBuffer.appendlong(maxUtilizedMemoryAvailable - memoryUsed)
        stringBuffer.append("/")
        stringBuffer.appendlong(Runtime_S.getRuntime().maxMemory() - memoryUsed)
        Return stringBuffer.toString()
    End Function
End Type

