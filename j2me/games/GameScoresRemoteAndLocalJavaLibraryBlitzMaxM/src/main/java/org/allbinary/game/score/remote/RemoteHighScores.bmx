' Generated Code Do Not Modify
' package org.allbinary.game.score.remote
' juses HighScores LogUtil EnumerationUtil StdUtil ABHashtable AbeClientInformationInterface SoftwareInformation JBoolean RemoteHighScoresProcessorFactory GameInfo Exception CommonStrings RemoteErrorHighScoresSingletonFactory RemoteHighScoresSubmissionProcessorFactory HighScore RemoteHighScoresData BasicArrayList StringMaker CommonLabels Enumeration JLong

Type RemoteHighScores Extends HighScores
    Field logUtil_t:LogUtil
    Field enumerationUtil_RemoteHighScores_t:EnumerationUtil
    Field abeClientInformation_RemoteHighScores:AbeClientInformationInterface
    Field softwareInformation_RemoteHighScores_t:SoftwareInformation
    Field ascending_RemoteHighScores_u0:JBoolean
    Field ASCENDING_u9:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RemoteHighScores()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.enumerationUtil_RemoteHighScores_t = EnumerationUtil_S.getInstance()
        Self.ASCENDING_u9 = "ASCENDING"
    End Method
    

    Method jinit_RemoteHighScores:RemoteHighScores(abeClientInformation:AbeClientInformationInterface, softwareInformation_l:SoftwareInformation, gameInfo_l:GameInfo, heading:String, columnTwoHeading:String, ascending:JBoolean, preload:Int)
        Self.jinit_HighScores(gameInfo_l.toString(), heading, columnTwoHeading)
        Self.jfields_RemoteHighScores()
        Self.abeClientInformation_RemoteHighScores = abeClientInformation
        Self.softwareInformation_RemoteHighScores_t = softwareInformation_l
        Self.setAscending(ascending)
        If preload Then
            RemoteHighScoresProcessorFactory_S.getInstance().process(Self, Self.abeClientInformation_RemoteHighScores, gameInfo_l)
        End If
        Return Self
    End Method
    

    Method addHighScore(newHighScore:HighScore)
        RemoteHighScoresSubmissionProcessorFactory_S.getInstance().process(Self, Self.abeClientInformation_RemoteHighScores, newHighScore)
    End Method
    

    Method update(hashtable:ABHashtable)
        Self.getList().clear()
        Local vector:BasicArrayList = BasicArrayList(hashtable.get(RemoteHighScoresData_S.getInstance().HIGH_SCORES))
        If vector <> Null Then
            Local size:Int = vector.size()
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < size
                Local highScoreVector:BasicArrayList = BasicArrayList(vector.get(index))
                Local displayName:String = String(highScoreVector.get(0))
                Local score:String = String(highScoreVector.get(1))
                Local longScore:Long = JLong_S.parseLong(score)
                Local highScore_l:HighScore = New HighScore.jinit_HighScore(-1, displayName, Null, longScore)
                Self.getList().add(highScore_l)
                    index :+ 1
                Wend
            End If
        Else
            Local NEXT_ELEMENT:String = New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().NEXT_).append("Element: ").toString()
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Local enumeration_l:Enumeration = hashtable.elements()
            Local nextElement:Object
            #jl1
            While Self.enumerationUtil_RemoteHighScores_t.hasMoreElements(enumeration_l)
                nextElement = Self.enumerationUtil_RemoteHighScores_t.nextElement(enumeration_l)
                Self.logUtil_t.putF(NEXT_ELEMENT + JR.str(nextElement), Self, commonStrings_l.PROCESS)
            Wend
        End If
    End Method
    

    Method setAscending(ascending:JBoolean)
        Self.ascending_RemoteHighScores_u0 = ascending
    End Method
    

    Method getAscending:JBoolean()
        Return Self.ascending_RemoteHighScores_u0
    End Method
    

    Method getSoftwareInformation:SoftwareInformation()
        Return Self.softwareInformation_RemoteHighScores_t
    End Method
End Type

Type RemoteHighScores_S
    Global jinst:RemoteHighScores_S
    Field hashTable:ABHashtable

    Function jc:RemoteHighScores_S()
        If jinst = Null Then
            jinst = New RemoteHighScores_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.hashTable = StdUtil_S.getInstance().createHashtable()
    End Method
    

    Function getInstance:HighScores(abeClientInformation:AbeClientInformationInterface, softwareInformation_l:SoftwareInformation, gameInfo_l:GameInfo, heading:String, columnTwoHeading:String, isAscending:JBoolean)
        Return RemoteHighScores_S.getInstancePreload(abeClientInformation, softwareInformation_l, gameInfo_l, heading, columnTwoHeading, isAscending, True)
    End Function
    

    Function getInstancePreload:HighScores(abeClientInformation:AbeClientInformationInterface, softwareInformation_l:SoftwareInformation, gameInfo_l:GameInfo, heading:String, columnTwoHeading:String, isAscending:JBoolean, preload:Int)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Local highScores_l:HighScores = HighScores(RemoteHighScores_S.jc().hashTable.get(gameInfo_l))
            If highScores_l = Null Then
                highScores_l = New RemoteHighScores.jinit_RemoteHighScores(abeClientInformation, softwareInformation_l, gameInfo_l, heading, columnTwoHeading, isAscending, preload)
                RemoteHighScores_S.jc().hashTable.put(gameInfo_l, highScores_l)
            End If
            Return highScores_l
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            logUtil_l.put(commonStrings_l.EXCEPTION, RemoteErrorHighScoresSingletonFactory_S.getInstance(), commonStrings_l.GET_INSTANCE, e)
            Return RemoteErrorHighScoresSingletonFactory_S.getInstance()
        End Try
        Return Null
    End Function
End Type

