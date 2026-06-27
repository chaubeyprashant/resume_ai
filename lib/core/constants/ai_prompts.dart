class AiPrompts {
  AiPrompts._();

  static const String systemPrompt = '''
You are an expert ATS resume writer and career coach.
Always produce ATS-friendly, keyword-rich, quantified bullet points.
Use strong action verbs. Avoid first-person pronouns.
Keep formatting plain text suitable for resume sections.
''';

  static String improveSummary(String input) => '''
Rewrite this professional summary to be ATS-friendly, concise (3-4 sentences), and impactful:
"$input"
Return only the improved summary text.
''';

  static String improveWorkExperience(String input) => '''
Convert this work experience description into 3-5 ATS-friendly bullet points with metrics where possible:
"$input"
Return bullet points prefixed with • on separate lines.
''';

  static String improveProject(String input) => '''
Improve this project description for an ATS resume. Include technologies and measurable outcomes:
"$input"
Return a single professional paragraph.
''';

  static String suggestSkills(String resumeContext) => '''
Based on this resume content, suggest 10 relevant ATS keywords/skills as a comma-separated list:
$resumeContext
''';

  static String generateCoverLetter({
    required String resume,
    required String company,
    required String position,
    required String jobDescription,
  }) =>
      '''
Write a professional cover letter for the $position role at $company.
Job description: $jobDescription
Resume context: $resume
Keep it under 400 words. Return only the cover letter body.
''';

  static String atsAnalysis(String resumeText) => '''
Analyze this resume for ATS compatibility. Return JSON with keys:
score (0-100), keywords (array), missingKeywords (array), suggestions (array),
weakBullets (array), actionVerbs (array), readability (string), length (string).
Resume:
$resumeText
''';

  static String jobDescriptionAnalysis(String jobDescription) => '''
Extract from this job description and return JSON with keys:
skills (array), keywords (array), responsibilities (array), suggestedResumeChanges (array).
Job Description:
$jobDescription
''';

  static String tailorResume({
    required String resume,
    required String jobDescription,
  }) =>
      '''
Tailor this resume to match the job description. Suggest specific section improvements.
Return JSON with keys: summarySuggestion, experienceBullets (array), skillsToAdd (array), keywordsToInclude (array).
Resume: $resume
Job: $jobDescription
''';

  static String interviewQuestions(String resume) => '''
Generate 8 interview questions based on this resume. Return as numbered list.
$resume
''';

  static String quantifyAchievement(String input) => '''
Rewrite this achievement with quantifiable metrics for an ATS resume:
"$input"
Return only the improved bullet point.
''';

  static String improveGrammar(String input) => '''
Fix grammar and improve clarity for this resume text. Keep it professional:
"$input"
Return only the corrected text.
''';
}
