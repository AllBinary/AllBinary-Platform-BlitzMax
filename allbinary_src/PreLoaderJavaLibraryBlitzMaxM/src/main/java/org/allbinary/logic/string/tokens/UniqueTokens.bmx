' Generated Code Do Not Modify
' package org.allbinary.logic.string.tokens
' juses BasicArrayListD BasicArrayList CommonPhoneStrings CommonSeps AbPathData HashSet Tokenizer Replace Exception JInteger NumberFormatException

Type UniqueTokens Extends JObject
    Field specialCharacters_UniqueTokens:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UniqueTokens()
        Self.specialCharacters_UniqueTokens = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_UniqueTokens:UniqueTokens()
        Self.jfields_UniqueTokens()
        Self.specialCharacters_UniqueTokens.add("!")
        Self.specialCharacters_UniqueTokens.add("@")
        Self.specialCharacters_UniqueTokens.add(CommonPhoneStrings_S.getInstance().POUND)
        Self.specialCharacters_UniqueTokens.add("$")
        Self.specialCharacters_UniqueTokens.add("%")
        Self.specialCharacters_UniqueTokens.add("^")
        Self.specialCharacters_UniqueTokens.add(CommonSeps_S.getInstance().AMPERSAND)
        Self.specialCharacters_UniqueTokens.add(CommonPhoneStrings_S.getInstance().STAR)
        Self.specialCharacters_UniqueTokens.add("(")
        Self.specialCharacters_UniqueTokens.add(")")
        Self.specialCharacters_UniqueTokens.add("-")
        Self.specialCharacters_UniqueTokens.add("_")
        Self.specialCharacters_UniqueTokens.add("+")
        Self.specialCharacters_UniqueTokens.add("=")
        Self.specialCharacters_UniqueTokens.add("\")
        Self.specialCharacters_UniqueTokens.add("|")
        Self.specialCharacters_UniqueTokens.add(AbPathData_S.getInstance().EXTENSION_SEP)
        Self.specialCharacters_UniqueTokens.add(",")
        Self.specialCharacters_UniqueTokens.add("<")
        Self.specialCharacters_UniqueTokens.add(">")
        Self.specialCharacters_UniqueTokens.add("?")
        Self.specialCharacters_UniqueTokens.add("/")
        Self.specialCharacters_UniqueTokens.add("~~")
        Self.specialCharacters_UniqueTokens.add("`")
        Return Self
    End Method
    

    Method getWhithoutDashesAndSkipNumberOnlyTokens:HashSet(stringVector:BasicArrayList)
        Try
            Local hashSet_l:HashSet = New HashSet.jinit_HashSet()
            Local index:Int = 0
            Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
            #jl1
            While index < stringVector.size()
                Local keywords:String = String(stringVector.get(index))
                Local tokenizer_l:Tokenizer = New Tokenizer.jinit_Tokenizer(commonSeps_l.COMMA)
                Local keywordVector:BasicArrayList = tokenizer_l.getTokensFromString(keywords, New BasicArrayListD.jinit_BasicArrayListD())
                If 1 Then
                    Local forIndex:Int = 0
                    #jl2
                    While forIndex < keywordVector.size()
                    Local cleanString:String = String(keywordVector.get(forIndex))
                    cleanString = (cleanString).Trim()
                    If JR.indexOf(cleanString, Chr(Asc("-"))) <> -1 Then
                        cleanString = New Replace.jinit_Replace("-", commonSeps_l.SPACE).all(cleanString)
                    End If
                    hashSet_l.add(cleanString)
                    If JR.indexOf(cleanString, Chr(Asc(" "))) <> -1 Then
                        Local spaceTokenizer:Tokenizer = New Tokenizer.jinit_Tokenizer(commonSeps_l.SPACE)
                        Local subKeywordVector:BasicArrayList = spaceTokenizer.getTokensFromString(cleanString, New BasicArrayListD.jinit_BasicArrayListD())
                        If 1 Then
                            Local spaceIndex:Int = 0
                            #jl3
                            While spaceIndex < subKeywordVector.size()
                            Local subCleanString:String = String(subKeywordVector.get(spaceIndex))
                            If (Not Self.isSpecialCharacter(subCleanString)) And (Not Self.numberOnly(subCleanString)) Then
                                hashSet_l.add(subCleanString)
                            End If
                                spaceIndex :+ 1
                            Wend
                        End If
                    End If
                        forIndex :+ 1
                    Wend
                End If
                index :+ 1
            Wend
            Return hashSet_l
        Catch e:Exception
            Throw e
        End Try
        Return Null
    End Method
    

    Method numberOnly:Int(subCleaningString:String)
        Try
            JInteger_S.parseInt(subCleaningString)
            Return True
        Catch e:NumberFormatException
            Return False
        End Try
        Return False
    End Method
    

    Method isSpecialCharacter:Int(subCleaningString:String)
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < Self.specialCharacters_UniqueTokens.size()
            If (subCleaningString).Compare(String(Self.specialCharacters_UniqueTokens.get(index))) = 0 Then
                Return True
            End If
                index :+ 1
            Wend
        End If
        Return False
    End Method
End Type

Type UniqueTokens_S
    Global jinst:UniqueTokens_S

    Function jc:UniqueTokens_S()
        If jinst = Null Then
            jinst = New UniqueTokens_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

