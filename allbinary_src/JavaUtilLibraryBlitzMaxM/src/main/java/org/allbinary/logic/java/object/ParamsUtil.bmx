' Generated Code Do Not Modify
' package org.allbinary.logic.java.anyType
' juses StringMaker

Type ParamsUtil Extends JObject
    

    Method jinit_ParamsUtil:ParamsUtil()
        Return Self
    End Method
End Type

Type ParamsUtil_S
    Global jinst:ParamsUtil_S

    Function jc:ParamsUtil_S()
        If jinst = Null Then
            jinst = New ParamsUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function viewParams:String(params:String[])
        If params <> Null Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < params.Length
                stringBuffer.append(" ")
                stringBuffer.append(params[index].getName())
                    index :+ 1
                Wend
            End If
            Return stringBuffer.toString()
        Else
            Return "Params Null"
        End If
        Return ""
    End Function
End Type

