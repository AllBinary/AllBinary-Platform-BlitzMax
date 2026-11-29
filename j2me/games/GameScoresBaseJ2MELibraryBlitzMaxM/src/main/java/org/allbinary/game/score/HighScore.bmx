' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses GameInfo JLong ByteArrayOutputStream DataOutputStream Exception CommonSeps StringMaker

Type HighScore Extends JObject
    Field id_HighScore:Int
    Field name_HighScore:String
    Field gameInfo_HighScore_t:GameInfo
    Field score_HighScore:Long
    Field scoreString_HighScore:String
    

    Method jinit_HighScore:HighScore(id:Int, name:String, gameInfo_l:GameInfo, score:Long)
        Self.id_HighScore = id
        Self.name_HighScore = name
        Self.gameInfo_HighScore_t = gameInfo_l
        Self.score_HighScore = score
        Self.scoreString_HighScore = JLong_S.toString(Self.score_HighScore)
        Return Self
    End Method
    

    Method getId:Int()
        Return Self.id_HighScore
    End Method
    

    Method getName:String()
        Return Self.name_HighScore
    End Method
    

    Method getScore:Long()
        Return Self.score_HighScore
    End Method
    

    Method getAsBytes:Int[]()
        Local byteArrayOutputStream_l:ByteArrayOutputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
        Local outputStream:DataOutputStream = New DataOutputStream.jinit_DataOutputStream(byteArrayOutputStream_l)
        outputStream.writeUTF(Self.getName())
        outputStream.writeLong(Self.getScore())
        Return byteArrayOutputStream_l.toByteArray()
    End Method
    

    Method getGameInfo:GameInfo()
        Return Self.gameInfo_HighScore_t
    End Method
    

    Method getScoreString:String()
        Return Self.scoreString_HighScore
    End Method
    

    Method setName(name:String)
        Self.name_HighScore = name
    End Method
    

    Method toString:String()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Return New StringMaker.jinit_StringMaker().append(Self.name_HighScore).append(commonSeps_l.COLON).appendlong(Self.score_HighScore).append(commonSeps_l.FORWARD_SLASH).append(Self.scoreString_HighScore).toString()
    End Method
End Type

Type HighScore_S
    Global jinst:HighScore_S

    Function jc:HighScore_S()
        If jinst = Null Then
            jinst = New HighScore_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

