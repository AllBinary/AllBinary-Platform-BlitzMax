' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses BaseTouchInput LogUtil BasicArrayListD BasicArrayList BasicArrayListUtil Exception

Type BasicTouchButtonsBuilder Extends BaseTouchInput
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicTouchButtonsBuilder()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_BasicTouchButtonsBuilder:BasicTouchButtonsBuilder()
        Self.jinit_BaseTouchInput()
        Self.jfields_BasicTouchButtonsBuilder()
        Return Self
    End Method
    

    Method getList:BasicArrayList()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.GET_LIST)
            Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Return list
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.GET_LIST, e)
            Return BasicArrayListUtil_S.getInstance().getImmutableInstance()
        End Try
        Return Null
    End Method
End Type

Type BasicTouchButtonsBuilder_S
    Global jinst:BasicTouchButtonsBuilder_S
    Field SINGLETON:BasicTouchButtonsBuilder

    Function jc:BasicTouchButtonsBuilder_S()
        If jinst = Null Then
            jinst = New BasicTouchButtonsBuilder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New BasicTouchButtonsBuilder.jinit_BasicTouchButtonsBuilder()
    End Method
    

    Function getInstance:BaseTouchInput()
        Return BasicTouchButtonsBuilder_S.jc().SINGLETON
    End Function
End Type

