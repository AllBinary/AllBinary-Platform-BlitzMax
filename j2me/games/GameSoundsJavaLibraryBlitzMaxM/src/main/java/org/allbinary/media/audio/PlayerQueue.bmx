' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses CommonStrings BasicArrayListD BasicArrayList PreLogUtil Exception Sound NoSound StringUtil StringMaker

Type PlayerQueue Extends JObject
    Field commonStrings_PlayerQueue_t:CommonStrings
    Field list_PlayerQueue_t:BasicArrayList
    Field max_PlayerQueue:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PlayerQueue()
        Self.commonStrings_PlayerQueue_t = CommonStrings_S.getInstance()
        Self.list_PlayerQueue_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_PlayerQueue:PlayerQueue(max:Int)
        Self.jfields_PlayerQueue()
        Self.max_PlayerQueue = max
        Return Self
    End Method
    

    Method add(sound_l:Sound)
        Try
            If (Not Self.list_PlayerQueue_t.contains(sound_l)) Then
                Self.list_PlayerQueue_t.add(sound_l)
            End If
        Catch e:Exception
            PreLogUtil_S.put(Self.commonStrings_PlayerQueue_t.EXCEPTION_t, Self, Self.commonStrings_PlayerQueue_t.ADD)
        End Try
    End Method
    

    Method process:Int()
        Local sound_l:Sound = NoSound_S.getInstance()
        Try
            Local played:Int = False
            If Self.list_PlayerQueue_t.size() > 0 Then
                sound_l = Sound(Self.list_PlayerQueue_t.removeAt(0))
                If sound_l <> Null Then
                    sound_l.getPlayerP().start()
                End If
                #jl1
                While Self.list_PlayerQueue_t.size() > Self.max_PlayerQueue
                    Self.list_PlayerQueue_t.removeAt(0)
                Wend
                played = True
            End If
            Return played
        Catch e:Exception
            Local resource:String = StringUtil_S.getInstance().EMPTY_STRING
            If sound_l <> Null Then
                resource = sound_l.getResource()
            End If
            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.commonStrings_PlayerQueue_t.EXCEPTION_LABEL).append(resource).toString(), Self, Self.commonStrings_PlayerQueue_t.PROCESS_t)
            Return False
        End Try
        Return False
    End Method
    

    Method clear()
        Self.list_PlayerQueue_t.clear()
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append(PlayerQueue_S.jc().TOTAL).appendint(Self.list_PlayerQueue_t.size()).toString()
    End Method
End Type

Type PlayerQueue_S
    Global jinst:PlayerQueue_S
    Field TOTAL:String

    Function jc:PlayerQueue_S()
        If jinst = Null Then
            jinst = New PlayerQueue_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.TOTAL = "Sounds In Queue: "
    End Method
End Type

