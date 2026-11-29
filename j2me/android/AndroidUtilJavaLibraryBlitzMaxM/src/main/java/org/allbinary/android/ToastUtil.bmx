' Generated Code Do Not Modify
' package org.allbinary.android
' juses LogUtil View Context Runnable Toast CommonStrings Exception

Type ToastUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ToastUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_ToastUtil:ToastUtil()
        Self.jfields_ToastUtil()
        Return Self
    End Method
    

    Method makeToast(view_l:View, context_l:Context, message:String, time:Int)
        view_l.post(New ToastUtil_MakeToast.jinit_ToastUtil_MakeToast(context_l, message, time))
    End Method
End Type

Type ToastUtil_S
    Global jinst:ToastUtil_S
    Field instance:ToastUtil

    Function jc:ToastUtil_S()
        If jinst = Null Then
            jinst = New ToastUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ToastUtil.jinit_ToastUtil()
    End Method
    

    Function getInstance:ToastUtil()
        Return ToastUtil_S.jc().instance
    End Function
End Type

Type ToastUtil_MakeToast Extends JObject Implements Runnable
    Field context_MakeToast_t:Context
    Field string__MakeToast_t:String
    Field time_MakeToast:Int
        

        Method jinit_ToastUtil_MakeToast:ToastUtil_MakeToast(context_l:Context, string__l:String, time:Int)
            Self.context_MakeToast_t = context_l
            Self.string__MakeToast_t = string__l
            Self.time_MakeToast = time
            Return Self
        End Method
        

        Method run()
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            Try
                Toast_S.makeText(Self.context_MakeToast_t, Self.string__MakeToast_t, Self.time_MakeToast).show()
            Catch e:Exception
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                logUtil_l.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.RUN, e)
            End Try
        End Method
End Type

Type ToastUtil_MakeToast_S
    Global jinst:ToastUtil_MakeToast_S

    Function jc:ToastUtil_MakeToast_S()
        If jinst = Null Then
            jinst = New ToastUtil_MakeToast_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

