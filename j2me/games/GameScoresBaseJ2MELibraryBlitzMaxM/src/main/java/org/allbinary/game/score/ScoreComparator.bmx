' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses RecordComparator LogUtil JLong ByteArrayInputStream DataInputStream CommonStrings EOFException IOException Exception

Type ScoreComparator Extends JObject Implements RecordComparator
    Field logUtil_t:LogUtil
    Field isHighestBest_ScoreComparator:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ScoreComparator()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ScoreComparator:ScoreComparator(isHighestBest:Int)
        Self.jfields_ScoreComparator()
        Self.isHighestBest_ScoreComparator = isHighestBest
        Return Self
    End Method
    

    Method getBestScore:Long()
        Return JR.iifL(Self.isHighestBest_ScoreComparator, JLong_S.jc().MAX_VALUE, 0)
    End Method
    

    Method compare:Int(recordOne:Int[], recordTwo:Int[])
        Local byteArrayInputStreamOne:ByteArrayInputStream = New ByteArrayInputStream.jinit_ByteArrayInputStream(recordOne)
        Local inputStreamOne:DataInputStream = New DataInputStream.jinit_DataInputStream(byteArrayInputStreamOne)
        Local byteArrayInputStreamTwo:ByteArrayInputStream = New ByteArrayInputStream.jinit_ByteArrayInputStream(recordTwo)
        Local inputStreamTwo:DataInputStream = New DataInputStream.jinit_DataInputStream(byteArrayInputStreamTwo)
        Local scoreOne:Long = 0:Long
        Local scoreTwo:Long = 0:Long
        Try
            inputStreamOne.readUTF()
            inputStreamTwo.readUTF()
            scoreOne = inputStreamOne.readLong()
            scoreTwo = inputStreamTwo.readLong()
        Catch e:EOFException
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "compare", e)
        Catch e:IOException
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "compare", e)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "compare", e)
        End Try
        If Self.isHighestBest_ScoreComparator Then
            Return Self.getHighTooLow(scoreOne, scoreTwo)
        Else
            Return Self.getLowTooHigh(scoreOne, scoreTwo)
        End If
        Return 0
    End Method
    

    Method getHighTooLow:Int(scoreOne:Long, scoreTwo:Long)
        If scoreOne > scoreTwo Then
            Return RecordComparator_S.jc().PRECEDES
        ElseIf scoreOne < scoreTwo Then
            Return RecordComparator_S.jc().FOLLOWS
        Else
            Return RecordComparator_S.jc().EQUIVALENT
        End If
        Return 0
    End Method
    

    Method getLowTooHigh:Int(scoreOne:Long, scoreTwo:Long)
        If scoreOne < scoreTwo Then
            Return RecordComparator_S.jc().PRECEDES
        ElseIf scoreOne > scoreTwo Then
            Return RecordComparator_S.jc().FOLLOWS
        Else
            Return RecordComparator_S.jc().EQUIVALENT
        End If
        Return 0
    End Method
End Type

Type ScoreComparator_S
    Global jinst:ScoreComparator_S

    Function jc:ScoreComparator_S()
        If jinst = Null Then
            jinst = New ScoreComparator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

