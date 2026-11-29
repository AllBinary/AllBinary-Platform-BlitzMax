' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses CommonStrings BasicArrayListUtil BasicArrayList

Type BaseTouchInput Extends JObject
    Field commonStrings_t:CommonStrings
    Field basicArrayListUtil_BaseTouchInput_t:BasicArrayListUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BaseTouchInput()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.basicArrayListUtil_BaseTouchInput_t = BasicArrayListUtil_S.getInstance()
    End Method
    

    Method jinit_BaseTouchInput:BaseTouchInput()
        Self.jfields_BaseTouchInput()
        Return Self
    End Method
    

    Method getList:BasicArrayList()
        Return Self.basicArrayListUtil_BaseTouchInput_t.getImmutableInstance()
    End Method
    

    Method toString:String()
        Return JR.className(Self)
    End Method
End Type

Type BaseTouchInput_S
    Global jinst:BaseTouchInput_S

    Function jc:BaseTouchInput_S()
        If jinst = Null Then
            jinst = New BaseTouchInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

