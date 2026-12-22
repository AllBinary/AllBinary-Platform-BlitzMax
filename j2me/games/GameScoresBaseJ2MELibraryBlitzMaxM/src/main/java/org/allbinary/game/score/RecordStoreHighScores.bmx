' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScores StdUtil ABHashtable LogUtil CommonStrings PlatformRecordIdUtil TsUtil GameInfo AbeClientInformationInterface RecordComparator StringMaker CommonSeps NullRecordStore RecordStore PreLogUtil RecordStoreException IOException Exception HighScore NullRecordFilter NullRecordComparator RecordEnumeration ScoreComparator ByteArrayInputStream DataInputStream BasicArrayListD BasicArrayList EOFException RecordStoreNotFoundException

Type RecordStoreHighScores Extends HighScores
    Field logUtil_t:LogUtil
    Field commonStrings_RecordStoreHighScores_t:CommonStrings
    Field platformRecordIdUtil_RecordStoreHighScores_t:PlatformRecordIdUtil
    Field tsUtil_RecordStoreHighScores_t:TsUtil
    Field RECORD_ID_RecordStoreHighScores:String
    Field MAXHIGHSCORES_RecordStoreHighScores:Int
    Field gameInfo_RecordStoreHighScores_t:GameInfo
    Field abeClientInformation_RecordStoreHighScores:AbeClientInformationInterface
    Field recordComparatorInterface_RecordStoreHighScores:RecordComparator

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RecordStoreHighScores()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_RecordStoreHighScores_t = CommonStrings_S.getInstance()
        Self.platformRecordIdUtil_RecordStoreHighScores_t = PlatformRecordIdUtil_S.getInstance()
        Self.tsUtil_RecordStoreHighScores_t = TsUtil_S.getInstance()
        Self.RECORD_ID_RecordStoreHighScores = "_HS"
        Self.MAXHIGHSCORES_RecordStoreHighScores = 100
    End Method
    

    Method jinit_RecordStoreHighScores:RecordStoreHighScores(abeClientInformation:AbeClientInformationInterface, gameInfo_l:GameInfo, name:String, heading:String, columnTwoHeading:String, recordComparatorInterface:RecordComparator)
        Self.jinit_HighScores(name, heading, columnTwoHeading)
        Self.jfields_RecordStoreHighScores()
        Self.abeClientInformation_RecordStoreHighScores = abeClientInformation
        Self.gameInfo_RecordStoreHighScores_t = gameInfo_l
        Self.recordComparatorInterface_RecordStoreHighScores = recordComparatorInterface
        Self.load()
        Return Self
    End Method
    

    Method getRecordId:String(abeClientInformation:AbeClientInformationInterface)
        Return Self.platformRecordIdUtil_RecordStoreHighScores_t.getRecordId(abeClientInformation, New StringMaker.jinit_StringMaker().append(CommonSeps_S.getInstance().UNDERSCORE).append(Self.getName()).append(Self.RECORD_ID_RecordStoreHighScores).toString())
    End Method
    

    Method addHighScore(newHighScore:HighScore)
        Local recordStore_l:RecordStore = NullRecordStore_S.jc().NULL_RECORD_STORE
        Try
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Adding HighScore: ").appendlong(newHighScore.getScore()).toString(), Self, Self.commonStrings_RecordStoreHighScores_t.ADD)
            If Self.isTooManyHighScores() Then
                Self.logUtil_t.putF("Removing Lowest Score", Self, Self.commonStrings_RecordStoreHighScores_t.ADD)
                Self.removeLowestHighScore()
            End If
            recordStore_l = RecordStore_S.openRecordStore(Self.getRecordId(Self.abeClientInformation_RecordStoreHighScores), True)
            Local highScoreBytes:Int[] = newHighScore.getAsBytes()
            Local recordId:Int = recordStore_l.addRecord(highScoreBytes, 0, highScoreBytes.Length)
            Self.load()
        Catch e:RecordStoreException
            Self.logUtil_t.put(Self.commonStrings_RecordStoreHighScores_t.EXCEPTION_t, Self, Self.commonStrings_RecordStoreHighScores_t.ADD, e)
        Catch e:IOException
            Self.logUtil_t.put(Self.commonStrings_RecordStoreHighScores_t.EXCEPTION_t, Self, Self.commonStrings_RecordStoreHighScores_t.ADD, e)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_RecordStoreHighScores_t.EXCEPTION_t, Self, Self.commonStrings_RecordStoreHighScores_t.ADD, e)
        Finally
            Try
                If recordStore_l <> Null Then
                    PreLogUtil_S.put("Closing RecordStore", Self, Self.commonStrings_RecordStoreHighScores_t.ADD)
                    recordStore_l.closeRecordStore()
                End If
            Catch e:RecordStoreException
                Self.logUtil_t.put(Self.commonStrings_RecordStoreHighScores_t.EXCEPTION_t, Self, Self.commonStrings_RecordStoreHighScores_t.ADD, e)
            End Try
        End Try
    End Method
    

    Method removeLowestHighScore()
        Local recordStore_l:RecordStore = NullRecordStore_S.jc().NULL_RECORD_STORE
        Try
            recordStore_l = RecordStore_S.openRecordStore(Self.getRecordId(Self.abeClientInformation_RecordStoreHighScores), True)
            Local recordEnum:RecordEnumeration = recordStore_l.enumerateRecords(NullRecordFilter_S.jc().NULL_RECORD_FILTER, NullRecordComparator_S.jc().NULL_RECORD_COMPARATOR, True)
            Local scoreComparator_l:ScoreComparator = (ScoreComparator(Self.recordComparatorInterface_RecordStoreHighScores))
            Local bestHighScore:HighScore = New HighScore.jinit_HighScore(-1, "none", GameInfo_S.jc().NONE, scoreComparator_l.getBestScore())
            Local recordAsBytes:Int[]
            Local byteArrayInputStream_l:ByteArrayInputStream
            Local inputStream:DataInputStream
            #jl1
            While recordEnum.hasNextElement()
                Local id:Int = recordEnum.nextRecordId()
                recordAsBytes = Self.tsUtil_RecordStoreHighScores_t.getRecord(recordStore_l, id)
                If recordAsBytes <> Null Then
                    byteArrayInputStream_l = New ByteArrayInputStream.jinit_ByteArrayInputStream(recordAsBytes)
                    inputStream = New DataInputStream.jinit_DataInputStream(byteArrayInputStream_l)
                    Local name:String = inputStream.readUTF()
                    Local nextScore:Long = inputStream.readLong()
                    Local nextCurrentHighScore:HighScore = New HighScore.jinit_HighScore(id, name, GameInfo_S.jc().NONE, nextScore)
                    Local jhaN76403:Int[] = nextCurrentHighScore.getAsBytes(); If Self.recordComparatorInterface_RecordStoreHighScores.compare(jhaN76403, bestHighScore.getAsBytes()) = RecordComparator_S.jc().FOLLOWS Then
                        bestHighScore = nextCurrentHighScore
                    End If
                End If
            Wend
            If bestHighScore.getId() <> -1 Then
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Removing Lowest HighScore: ").appendlong(bestHighScore.getScore()).toString(), Self, Self.commonStrings_RecordStoreHighScores_t.LOAD)
                recordStore_l.deleteRecord(bestHighScore.getId())
            End If
        Catch e:RecordStoreException
            Self.logUtil_t.put(Self.commonStrings_RecordStoreHighScores_t.EXCEPTION_t, Self, "removeLowestHighScore", e)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_RecordStoreHighScores_t.EXCEPTION_t, Self, "removeLowestHighScore", e)
        Finally
            Try
                If recordStore_l <> Null Then
                    PreLogUtil_S.put("Closing RecordStore", Self, "removeLowestHighScore")
                    recordStore_l.closeRecordStore()
                End If
            Catch e:RecordStoreException
                Self.logUtil_t.put(Self.commonStrings_RecordStoreHighScores_t.EXCEPTION_t, Self, "removeLowestHighScore", e)
            End Try
        End Try
    End Method
    

    Method load()
        Local recordStore_l:RecordStore = NullRecordStore_S.jc().NULL_RECORD_STORE
        Try
            recordStore_l = RecordStore_S.openRecordStore(Self.getRecordId(Self.abeClientInformation_RecordStoreHighScores), True)
            Self.setList(New BasicArrayListD.jinit_BasicArrayListD())
            Local recordEnum:RecordEnumeration = recordStore_l.enumerateRecords(NullRecordFilter_S.jc().NULL_RECORD_FILTER, NullRecordComparator_S.jc().NULL_RECORD_COMPARATOR, True)
            Local recordAsBytes:Int[]
            Local byteArrayInputStream_l:ByteArrayInputStream
            Local inputStream:DataInputStream
            #jl2
            While recordEnum.hasNextElement()
                Local id:Int = recordEnum.nextRecordId()
                recordAsBytes = Self.tsUtil_RecordStoreHighScores_t.getRecord(recordStore_l, id)
                If recordAsBytes <> Null Then
                    byteArrayInputStream_l = New ByteArrayInputStream.jinit_ByteArrayInputStream(recordAsBytes)
                    inputStream = New DataInputStream.jinit_DataInputStream(byteArrayInputStream_l)
                    Try
                        Local name:String = inputStream.readUTF()
                        Local score:Long = inputStream.readLong()
                        Local newHighScore:HighScore = New HighScore.jinit_HighScore(id, name, GameInfo_S.jc().NONE, score)
                        Local list:BasicArrayList = Self.getList()
                        Local size:Int = list.size()
                        Local lastIndex:Int = size
                        If 1 Then
                            Local index:Int = 0
                            #jl3
                            While index < size
                            Local highScore_l:HighScore = HighScore(list.objectArray[index])
                            Local jhaN78099:Int[] = newHighScore.getAsBytes(); If Self.recordComparatorInterface_RecordStoreHighScores.compare(jhaN78099, highScore_l.getAsBytes()) = RecordComparator_S.jc().PRECEDES Then
                                lastIndex = index
                                Exit jl3
                            End If
                                index :+ 1
                            Wend
                        End If
                        list.addAt(lastIndex, newHighScore)
                    Catch e:EOFException
                        Self.logUtil_t.put("EOF", Self, Self.commonStrings_RecordStoreHighScores_t.LOAD, e)
                        Throw e
                    End Try
                End If
            Wend
        Catch e:RecordStoreNotFoundException
            Self.logUtil_t.put("No High Scores", Self, Self.commonStrings_RecordStoreHighScores_t.LOAD, e)
        Catch e:RecordStoreException
            Self.logUtil_t.put(Self.commonStrings_RecordStoreHighScores_t.UNKNOWN, Self, Self.commonStrings_RecordStoreHighScores_t.LOAD, e)
        Catch e:IOException
            Self.logUtil_t.put(Self.commonStrings_RecordStoreHighScores_t.UNKNOWN, Self, Self.commonStrings_RecordStoreHighScores_t.LOAD, e)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_RecordStoreHighScores_t.UNKNOWN, Self, Self.commonStrings_RecordStoreHighScores_t.LOAD, e)
        Finally
            Try
                If recordStore_l <> Null Then
                    PreLogUtil_S.put("Closing RecordStore", Self, Self.commonStrings_RecordStoreHighScores_t.LOAD)
                    recordStore_l.closeRecordStore()
                End If
            Catch e:RecordStoreException
                Self.logUtil_t.put(Self.commonStrings_RecordStoreHighScores_t.EXCEPTION_t, Self, Self.commonStrings_RecordStoreHighScores_t.LOAD, e)
            End Try
        End Try
    End Method
    

    Method isTooManyHighScores:Int()
        If (Self.getList() <> Null) And (Self.getList().size() < Self.MAXHIGHSCORES_RecordStoreHighScores) Then
            Return False
        Else
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("HighScores RecordStore Max Reached: ").appendint(Self.MAXHIGHSCORES_RecordStoreHighScores).toString(), Self, "isTooManyHighScores")
            Return True
        End If
        Return False
    End Method
    

    Method isBestScore:Int(newHighScore:HighScore)
        Try
            If (Not Self.isTooManyHighScores()) Then
                Self.logUtil_t.putF("Slot Available for a High Score", Self, "isBestScore")
                Return True
            Else
                Local list:BasicArrayList = Self.getList()
                Local size:Int = list.size()
                If 1 Then
                    Local index:Int = 0
                    #jl4
                    While index < size
                    Local highScore_l:HighScore = HighScore(list.objectArray[index])
                    Local jhaN79322:Int[] = newHighScore.getAsBytes(); If Self.recordComparatorInterface_RecordStoreHighScores.compare(jhaN79322, highScore_l.getAsBytes()) = RecordComparator_S.jc().FOLLOWS Then
                        Self.logUtil_t.putF("Obtained a High Score", Self, "isBestScore")
                        Return True
                    End If
                        index :+ 1
                    Wend
                End If
            End If
            Self.logUtil_t.putF("Not a High Score", Self, "isBestScore")
            Return False
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_RecordStoreHighScores_t.EXCEPTION_t, Self, Self.commonStrings_RecordStoreHighScores_t.ADD, e)
            Throw e
        End Try
        Return False
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Super.toString())
        Local list:BasicArrayList = Self.getList()
        Local size:Int = list.size()
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < size
            Local highScore_l:HighScore = HighScore(list.objectArray[index])
            stringBuffer.append(highScore_l.getScoreString())
            stringBuffer.append(CommonSeps_S.getInstance().COMMA_SEP)
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Method
End Type

Type RecordStoreHighScores_S
    Global jinst:RecordStoreHighScores_S
    Field hashTable_t:ABHashtable

    Function jc:RecordStoreHighScores_S()
        If jinst = Null Then
            jinst = New RecordStoreHighScores_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.hashTable_t = StdUtil_S.getInstance().createHashtable()
    End Method
    

    Function getInstance:HighScores(abeClientInformation:AbeClientInformationInterface, gameInfo_l:GameInfo, highScoreName:String, heading:String, columnTwoHeading:String, recordComparatorInterface:RecordComparator)
        Local highScoresCanBeNull:Object = RecordStoreHighScores_S.jc().hashTable_t.get(highScoreName)
        If highScoresCanBeNull = Null Then
            Local highScores_l:HighScores = New RecordStoreHighScores.jinit_RecordStoreHighScores(abeClientInformation, gameInfo_l, highScoreName, heading, columnTwoHeading, recordComparatorInterface)
            RecordStoreHighScores_S.jc().hashTable_t.put(highScores_l.getName(), highScores_l)
            Return highScores_l
        End If
        Return HighScores(highScoresCanBeNull)
    End Function
End Type

