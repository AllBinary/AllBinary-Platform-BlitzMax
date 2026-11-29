' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses StringUtil StringMaker

Type Input Extends JObject
    Field id_Input:Int
    Field name_Input:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Input()
        Self.name_Input = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method jinit_Input:Input(id:Int, name:String)
        Self.jfields_Input()
        Self.setId(id)
        Self.setName(name)
        Return Self
    End Method
    

    Method getId:Int()
        Return Self.id_Input
    End Method
    

    Method setId(key:Int)
        Self.id_Input = key
    End Method
    

    Method getName:String()
        Return Self.name_Input
    End Method
    

    Method setName(keyName:String)
        Self.name_Input = keyName
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Name: ")
        stringBuffer.append(Self.getName())
        stringBuffer.append(" Id: ")
        stringBuffer.appendint(Self.getId())
        Return stringBuffer.toString()
    End Method
End Type

Type Input_S
    Global jinst:Input_S

    Function jc:Input_S()
        If jinst = Null Then
            jinst = New Input_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

