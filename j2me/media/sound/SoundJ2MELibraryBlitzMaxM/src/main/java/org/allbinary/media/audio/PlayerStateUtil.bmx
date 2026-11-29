' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses CommonStrings Player

Type PlayerStateUtil Extends JObject
    Field commonStrings_PlayerStateUtil_t:CommonStrings
    Field UNREALIZED:String
    Field REALIZED:String
    Field PREFETCHED:String
    Field STARTED:String
    Field CLOSED:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PlayerStateUtil()
        Self.commonStrings_PlayerStateUtil_t = CommonStrings_S.getInstance()
        Self.UNREALIZED = "UNREALIZED"
        Self.REALIZED = "REALIZED"
        Self.PREFETCHED = "PREFETCHED"
        Self.STARTED = "STARTED"
        Self.CLOSED = "CLOSED"
    End Method

    Method jinit_PlayerStateUtil:PlayerStateUtil()
        Self.jfields_PlayerStateUtil()
        Return Self
    End Method
    

    Method convert:String(state:Int)
        If state = Player_S.jc().UNREALIZED Then
            Return Self.UNREALIZED
        ElseIf state = Player_S.jc().REALIZED Then
            Return Self.REALIZED
        ElseIf state = Player_S.jc().PREFETCHED Then
            Return Self.PREFETCHED
        ElseIf state = Player_S.jc().STARTED Then
            Return Self.STARTED
        ElseIf state = Player_S.jc().CLOSED Then
            Return Self.CLOSED
        End If
        Return Self.commonStrings_PlayerStateUtil_t.UNKNOWN
    End Method
End Type

Type PlayerStateUtil_S
    Global jinst:PlayerStateUtil_S
    Field instance:PlayerStateUtil

    Function jc:PlayerStateUtil_S()
        If jinst = Null Then
            jinst = New PlayerStateUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PlayerStateUtil.jinit_PlayerStateUtil()
    End Method
    

    Function getInstance:PlayerStateUtil()
        Return PlayerStateUtil_S.jc().instance
    End Function
End Type

