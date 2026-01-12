library(shiny)
library(shinythemes)
library(shinyjs)
library(rmarkdown)
library(httr)

ui <- fluidPage(
  theme = shinytheme("flatly"),
  useShinyjs(),
  titlePanel("???? Bioinformatics Project Proposal Generator"),
  
  sidebarLayout(
    sidebarPanel(
      width = 3,
      h3("Proposal Details", style = "color: #2c3e50;"),
      
      # Basic Information
      textInput("title", "Project Title:", "Novel Bioinformatics Approach for Cancer Genomics"),
      textInput("instigators", "Project Instigators:", "Dr. Jane Smith, University of Bioinformatics; Dr. John Doe, Institute of Genomics"),
      textAreaInput("abstract", "Abstract:", 
                    "This project aims to develop a novel bioinformatics pipeline for identifying cancer biomarkers from multi-omics data. Our approach integrates machine learning with network analysis to uncover previously undetectable patterns in cancer progression.", 
                    rows = 5),
      textAreaInput("introduction", "Introduction and Prior Work:", 
                    "Cancer genomics has seen tremendous advances in recent years, but integration of multi-omics data remains challenging. Previous approaches by Author et al. (2020) and Researcher et al. (2021) have made progress but lack comprehensive integration frameworks.", 
                    rows = 5),
      
      # Resources
      textAreaInput("computational", "Computational Requirements:", 
                    "- GPU: 4x NVIDIA V100 (4000 GPU hours)\n- RAM: 512GB minimum\n- Storage: 20TB for datasets and intermediate results", 
                    rows = 4),
      textInput("timeline", "Project Timeline:", "12 months"),
      textInput("personnel", "Personnel Requirements:", "2 bioinformaticians, 1 domain expert, 1 software engineer"),
      
      # Impact and Reproducibility
      textAreaInput("impact", "Broader Impact:", 
                    "This project will provide the research community with a robust tool for multi-omics integration, potentially accelerating biomarker discovery and personalized medicine approaches.", 
                    rows = 4),
      textAreaInput("reproducibility", "Reproducibility Measures:", 
                    "- All code will be containerized using Docker\n- Complete documentation of all analysis steps\n- Public release of processed datasets where possible", 
                    rows = 4),
      
      # Action buttons
      actionButton("generate", "Generate Proposal", class = "btn-primary", icon = icon("file")),
      actionButton("preview", "Preview Proposal", class = "btn-info", icon = icon("eye")),
      br(), br(),
      downloadButton("download", "Download Proposal"),
      
      # GitHub integration
      wellPanel(
        h4("GitHub Integration", style = "color: #2c3e50; margin-top: 0;"),
        textInput("repo_name", "Repository Name:", "bioinformatics-project"),
        textInput("github_username", "GitHub Username:", ""),
        passwordInput("github_token", "GitHub Personal Access Token:", ""),
        textAreaInput("repo_description", "Repository Description:", 
                      "A bioinformatics project for multi-omics data analysis", rows = 2),
        checkboxInput("private_repo", "Private Repository", value = FALSE),
        actionButton("create_repo", "Create GitHub Repository", 
                     class = "btn-success", icon = icon("github"))
      )
    ),
    
    mainPanel(
      width = 9,
      tabsetPanel(
        tabPanel("Proposal Editor",
                 h3("Deliverables", style = "color: #3498db;"),
                 
                 # Datasets
                 wellPanel(
                   h4("Datasets", style = "color: #2c3e50;"),
                   textInput("dataset_scope", "Size & Scope:", "10TB of multi-omics data from TCGA and GEO databases"),
                   textInput("dataset_resources", "Resources Needed:", "High-performance computing cluster with 20TB storage"),
                   selectInput("dataset_license", "Licensing:", 
                               choices = c("MIT", "GPL-3", "Apache-2.0", "CC-BY-4.0", "Other"), selected = "MIT")
                 ),
                 
                 # Models
                 wellPanel(
                   h4("Models", style = "color: #2c3e50;"),
                   textInput("model_quantity", "Quantity & Type:", "3 deep learning models for genomics, transcriptomics, and proteomics integration"),
                   textInput("model_scale", "Scale:", "Models with 5-10 million parameters each"),
                   textAreaInput("model_specializations", "Specializations:", 
                                 "- CNN architecture for genomic sequences\n- Transformer model for gene expression\n- Graph neural network for protein interactions", 
                                 rows = 3)
                 ),
                 
                 # APIs
                 wellPanel(
                   h4("APIs", style = "color: #2c3e50;"),
                   textInput("api_type", "Type & Integration:", "REST API with R and Python client libraries"),
                   textAreaInput("api_documentation", "Documentation:", 
                                 "Comprehensive API documentation with examples for all endpoints and client libraries", 
                                 rows = 3)
                 ),
                 
                 # Publications
                 wellPanel(
                   h4("Publications", style = "color: #2c3e50;"),
                   textInput("paper_target", "Paper Target:", "Nature Biotechnology or Bioinformatics"),
                   textAreaInput("paper_evaluation", "Evaluation Methodology:", 
                                 "Comparison against existing methods using standard benchmarks and novel validation datasets", 
                                 rows = 3),
                   textInput("paper_dissemination", "Dissemination:", 
                             "Conference presentations at ISMB and RECOMB, along with blog posts and tutorials")
                 ),
                 
                 # Additional sections
                 h3("Additional Information", style = "color: #3498db;"),
                 
                 wellPanel(
                   h4("Failure Cases", style = "color: #2c3e50;"),
                   textAreaInput("failure_cases", "Exit Strategies:", 
                                 "If integration proves too challenging, focus on individual omics analyses and publish method improvements separately", 
                                 rows = 3)
                 ),
                 
                 wellPanel(
                   h4("Preliminary Findings", style = "color: #2c3e50;"),
                   textAreaInput("preliminary_findings", "Preliminary Results:", 
                                 "Initial tests show 15% improvement in biomarker detection compared to existing methods on synthetic data", 
                                 rows = 3)
                 ),
                 
                 wellPanel(
                   h4("Next Steps", style = "color: #2c3e50;"),
                   textAreaInput("next_steps", "Future Directions:", 
                                 "Extension to single-cell multi-omics, integration with clinical data, development of user-friendly web interface", 
                                 rows = 3)
                 ),
                 
                 wellPanel(
                   h4("Known Contributors", style = "color: #2c3e50;"),
                   textAreaInput("contributors", "Community Members:", 
                                 "Dr. Alex Johnson (protein modeling), Dr. Maria Garcia (clinical validation), BioDataX community members", 
                                 rows = 3)
                 )
        ),
        
        tabPanel("Proposal Preview",
                 uiOutput("proposal_preview")),
        
        tabPanel("About",
                 div(style = "padding: 20px; text-align: justify;",
                     h2("About This Proposal Generator", style = "color: #2c3e50; border-bottom: 2px solid #3498db; padding-bottom: 10px;"),
                     
                     div(style = "background-color: #e8f4f8; padding: 20px; border-radius: 10px; border-left: 5px solid #3498db; margin-bottom: 20px;",
                         h3("Application Overview", style = "color: #3498db;"),
                         p("This Shiny application helps bioinformaticians and researchers create comprehensive project proposals following best practices for GitHub-based bioinformatics projects. The template includes all essential sections recommended for bioinformatics project proposals."),
                         p("The generator creates proposals in Markdown format suitable for GitHub README files, with proper formatting and structure that follows community standards.")
                     ),
                     
                     div(style = "background-color: #eafaf1; padding: 20px; border-radius: 10px; border-left: 5px solid #27ae60; margin-bottom: 20px;",
                         h3("Template Features", style = "color: #27ae60;"),
                         tags$ul(
                           tags$li("Based on OpenBioML's project proposal structure"),
                           tags$li("Includes all essential sections for bioinformatics projects"),
                           tags$li("Emphasis on reproducibility and open science practices"),
                           tags$li("GitHub integration for direct repository creation"),
                           tags$li("Customizable deliverables and resource requirements")
                         )
                     ),
                     
                     div(style = "background-color: #fef5e7; padding: 20px; border-radius: 10px; border-left: 5px solid #f39c12;",
                         h3("How to Use", style = "color: #f39c12;"),
                         tags$ol(
                           tags$li("Fill in all relevant sections of the proposal"),
                           tags$li("Use the Preview tab to review your proposal"),
                           tags$li("Download the Markdown file or push directly to GitHub"),
                           tags$li("Customize further in your preferred text editor if needed")
                         )
                     )
                 )
        )
      )
    )
  )
)

server <- function(input, output, session) {
  
  # Generate proposal content
  proposal_content <- reactive({
    paste0(
      "# ???? ", input$title, "\n\n",
      "## ???? Project Instigators\n", input$instigators, "\n\n",
      "---\n\n",
      "## ???? Abstract\n", input$abstract, "\n\n",
      "## ???? Introduction and Prior Work\n", input$introduction, "\n\n",
      "## ???? Deliverables\n\n",
      "### Datasets\n",
      "- **Size & Scope**: ", input$dataset_scope, "\n",
      "- **Resources Needed**: ", input$dataset_resources, "\n",
      "- **Licensing**: ", input$dataset_license, " license\n\n",
      "### Models\n",
      "- **Quantity & Type**: ", input$model_quantity, "\n",
      "- **Scale**: ", input$model_scale, "\n",
      "- **Specializations**: \n", 
      gsub("\n", "\n  ", paste0("  ", input$model_specializations)), "\n\n",
      "### APIs\n",
      "- **Type & Integration**: ", input$api_type, "\n",
      "- **Documentation**: ", input$api_documentation, "\n\n",
      "### Publications\n",
      "- **Paper Target**: ", input$paper_target, "\n",
      "- **Evaluation**: ", input$paper_evaluation, "\n",
      "- **Dissemination**: ", input$paper_dissemination, "\n\n",
      "## ?????? Resources\n\n",
      "### Requirements\n",
      "- **Computational**: \n", 
      gsub("\n", "\n  ", paste0("  ", input$computational)), "\n",
      "- **Temporal**: ", input$timeline, "\n",
      "- **Personnel**: ", input$personnel, "\n\n",
      "### Timeline\n",
      "| Phase | Duration | Key Deliverables |\n",
      "|-------|----------|------------------|\n",
      "| Data Collection | 3 months | Curated multi-omics dataset |\n",
      "| Model Development | 4 months | Integrated analysis pipeline |\n",
      "| Validation | 3 months | Benchmark results and comparisons |\n",
      "| Documentation | 2 months | Tutorials and API documentation |\n\n",
      "## ???? Broader Impact\n", input$impact, "\n\n",
      "## ???? Reproducibility\n", input$reproducibility, "\n\n",
      "## ?????? Failure Cases\n", input$failure_cases, "\n\n",
      "## ???? Preliminary Findings\n", input$preliminary_findings, "\n\n",
      "## ???? Next Steps\n", input$next_steps, "\n\n",
      "## ???? Known Contributors\n", input$contributors, "\n\n",
      "## ???? GitHub Repository Structure\n",
      "```\n",
      "project-name/\n",
      "????????? data/          # Raw and processed datasets\n",
      "????????? scripts/       # Analysis code and pipelines\n",
      "????????? models/        # Trained models and weights\n",
      "????????? api/           # REST API implementation\n",
      "????????? docs/          # Documentation\n",
      "????????? README.md      # Project overview\n",
      "????????? LICENSE        # ", input$dataset_license, " license\n",
      "```\n\n",
      "## ???? Version Control & Collaboration\n",
      "- Git for version control with regular commits\n",
      "- Branching strategy for features/experiments\n",
      "- Issue tracking and project boards for task management\n\n",
      "## ???? Licensing\n",
      "**Recommended**: ", input$dataset_license, " License - Permissive and widely accepted in scientific community\n\n",
      "## ???? Best Practices\n",
      "1. **Clear Documentation**: Comprehensive README with installation/usage instructions\n",
      "2. **Code Quality**: Consistent style, comments, and modular design\n",
      "3. **Regular Updates**: Demonstrate ongoing engagement and improvement\n",
      "4. **Community Engagement**: Welcome contributions and address issues promptly\n\n",
      "---\n",
      "*Proposal generated using Bioinformatics Project Proposal Generator on ", format(Sys.Date(), "%B %d, %Y"), "*"
    )
  })
  
  # Preview proposal
  output$proposal_preview <- renderUI({
    req(input$preview)
    
    # Create temporary file for rendering
    temp_file <- tempfile(fileext = ".md")
    writeLines(proposal_content(), temp_file)
    
    # Render the markdown
    html_content <- markdown::markdownToHTML(temp_file, fragment.only = TRUE)
    
    # Return the rendered content
    HTML(html_content)
  })
  
  # Download proposal
  output$download <- downloadHandler(
    filename = function() {
      paste0("bioinformatics-proposal-", format(Sys.Date(), "%Y%m%d"), ".md")
    },
    content = function(file) {
      writeLines(proposal_content(), file)
    }
  )
  
  # Create GitHub repository
  observeEvent(input$create_repo, {
    # Validate inputs
    if (input$github_username == "" || input$github_token == "" || input$repo_name == "") {
      showModal(modalDialog(
        title = "Error",
        "Please provide GitHub username, token, and repository name.",
        easyClose = TRUE
      ))
      return()
    }
    
    tryCatch({
      # Create GitHub repository using API
      api_url <- "https://api.github.com/user/repos"
      auth_token <- paste("token", input$github_token)
      
      repo_data <- list(
        name = input$repo_name,
        description = input$repo_description,
        private = input$private_repo,
        auto_init = FALSE
      )
      
      # Create the repository
      response <- POST(
        api_url,
        add_headers(Authorization = auth_token, "User-Agent" = "R"),
        body = repo_data,
        encode = "json"
      )
      
      if (status_code(response) %in% c(200, 201)) {
        # Repository created successfully
        repo_info <- content(response)
        repo_url <- repo_info$html_url
        
        # Create README with proposal content
        readme_content <- paste0(
          "# ", input$repo_name, "\n\n",
          input$repo_description, "\n\n",
          "## Project Proposal\n\n",
          proposal_content()
        )
        
        # Encode content to base64 for GitHub API
        encoded_content <- base64enc::base64encode(charToRaw(readme_content))
        
        # Create README file
        create_file_url <- paste0("https://api.github.com/repos/", input$github_username, "/", input$repo_name, "/contents/README.md")
        file_data <- list(
          message = "Initial commit: Project proposal",
          content = encoded_content
        )
        
        file_response <- PUT(
          create_file_url,
          add_headers(Authorization = auth_token, "User-Agent" = "R"),
          body = file_data,
          encode = "json"
        )
        
        # Show success message
        showModal(modalDialog(
          title = "Success",
          HTML(paste0(
            "Repository created successfully!<br><br>",
            "You can access your repository at: <a href='", repo_url, "' target='_blank'>", repo_url, "</a><br><br>",
            "The project proposal has been added as README.md."
          )),
          easyClose = TRUE
        ))
      } else {
        # Show error message
        error_content <- content(response)
        showModal(modalDialog(
          title = "Error",
          paste("Failed to create repository:", error_content$message),
          easyClose = TRUE
        ))
      }
    }, error = function(e) {
      showModal(modalDialog(
        title = "Error",
        paste("An error occurred:", e$message),
        easyClose = TRUE
      ))
    })
  })
}

# Run the application
shinyApp(ui, server)