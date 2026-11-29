' Generated Code Do Not Modify
' package org.allbinary.logic.java.anyType
' juses StringMaker Method_ ParamsUtil

Type MethodUtil Extends JObject
    

    Method jinit_MethodUtil:MethodUtil()
        Return Self
    End Method
End Type

Type MethodUtil_S
    Global jinst:MethodUtil_S

    Function jc:MethodUtil_S()
        If jinst = Null Then
            jinst = New MethodUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function viewAll:String(myClass:String, lineBreak:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local method__l:Method_[] = myClass.getMethods()
        stringBuffer.append("Methods: ")
        stringBuffer.append(lineBreak)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < method__l.Length
            stringBuffer.append(method__l[index].getReturnType().getName())
            stringBuffer.append(" ")
            stringBuffer.append(method__l[index].getName())
            stringBuffer.append("(")
            ParamsUtil_S.viewParams(method__l[index].getParameterTypes())
            stringBuffer.append(")")
            stringBuffer.append(lineBreak)
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Function
End Type

