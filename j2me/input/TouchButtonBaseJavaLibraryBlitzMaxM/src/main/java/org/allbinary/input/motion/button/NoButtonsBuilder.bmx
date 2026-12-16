' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses BaseTouchInput LogUtil BasicArrayListUtil BasicArrayList Exception

Type NoButtonsBuilder Extends BaseTouchInput
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NoButtonsBuilder()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_NoButtonsBuilder:NoButtonsBuilder()
        Self.jinit_BaseTouchInput()
        Self.jfields_NoButtonsBuilder()
        Return Self
    End Method
    

    Method getList:BasicArrayList()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
            Local list:BasicArrayList = BasicArrayListUtil_S.getInstance().getImmutableInstance()
            Return list
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.GET_LIST, e)
            Return BasicArrayListUtil_S.getInstance().getImmutableInstance()
        End Try
        Return Null
    End Method
End Type

Type NoButtonsBuilder_S
    Global jinst:NoButtonsBuilder_S

    Function jc:NoButtonsBuilder_S()
        If jinst = Null Then
            jinst = New NoButtonsBuilder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

