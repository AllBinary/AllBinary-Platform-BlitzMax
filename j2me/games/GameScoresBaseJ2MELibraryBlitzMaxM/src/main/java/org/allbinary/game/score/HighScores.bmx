' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScoresInterface BasicArrayListD BasicArrayList HighScore Exception StringMaker CommonSeps CommonLabels

Type HighScores Extends JObject Implements HighScoresInterface
    Field orderedHighScoresList_HighScores:BasicArrayList
    Field name_HighScores:String
    Field heading_HighScores:String
    Field columnOneHeading_HighScores:String
    Field columnTwoHeading_HighScores:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HighScores()
        Self.orderedHighScoresList_HighScores = New BasicArrayListD.jinit_BasicArrayListD()
        Self.columnOneHeading_HighScores = "Name"
    End Method
    

    Method jinit_HighScores:HighScores(name:String, heading:String, columnTwoHeading:String)
        Self.jfields_HighScores()
        Self.name_HighScores = name
        Self.heading_HighScores = heading
        Self.columnTwoHeading_HighScores = columnTwoHeading
        Return Self
    End Method
    

    Method setList(orderedHighScoresList:BasicArrayList)
        Self.orderedHighScoresList_HighScores = orderedHighScoresList
    End Method
    

    Method getList:BasicArrayList()
        Return Self.orderedHighScoresList_HighScores
    End Method
    

    Method getName:String()
        Return Self.name_HighScores
    End Method
    

    Method getTotal:Int()
        Return Self.getList().size()
    End Method
    

    Method addHighScore(newHighScore:HighScore)
        Self.orderedHighScoresList_HighScores.add(newHighScore)
    End Method
    

    Method getHeading:String()
        Return Self.heading_HighScores
    End Method
    

    Method getColumnOneHeading:String()
        Return Self.columnOneHeading_HighScores
    End Method
    

    Method getColumnTwoHeading:String()
        Return Self.columnTwoHeading_HighScores
    End Method
    

    Method isBestScore:Int(newHighScore:HighScore)
        Return False
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("HighScores: ")
        stringBuffer.append(Self.heading_HighScores)
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(CommonLabels_S.getInstance().TOTAL_LABEL)
        stringBuffer.appendint(Self.orderedHighScoresList_HighScores.size())
        Return stringBuffer.toString()
    End Method
End Type

Type HighScores_S
    Global jinst:HighScores_S

    Function jc:HighScores_S()
        If jinst = Null Then
            jinst = New HighScores_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

