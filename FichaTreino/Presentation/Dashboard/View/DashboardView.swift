//
//  DashboardView.swift
//  FichaTreino
//
//  Created by Jonathas Moraes on 07/08/26.
//

import SwiftUI

struct DashboardView<ViewModel: DashboardViewModelProtocol>: View {
    
    @Environment(AppCoordinator.self) private var coordinator
    
    @ObservedObject
    private var viewModel: ViewModel
    
    init(viewModel: ViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ZStack(alignment: .bottom) {

            Color(.systemGroupedBackground)
                .edgesIgnoringSafeArea(.all)

            ScrollView(
                showsIndicators: false
            ) {

                VStack(spacing: 16) {

                    // Espaço para o status bar
                    Spacer()
                        .frame(height: 8)

                    Button(action: {
                        viewModel.openProfile()
                    }) {
                        ProfileCard()
                    }

                    TodayWorkoutCard()

                    HistoryCard()

                    WorkoutListCard(
                        workouts: viewModel.workouts
                    )

                    // Espaço para a TabBar
                    Spacer()
                        .frame(height: 80)
                }
                .padding(.horizontal, 16)
            }

            BottomTabBar(
                selectedTab: $viewModel.selectedTab
            )
        }
        .edgesIgnoringSafeArea(.bottom)
        .padding(.bottom, 5)
        .onAppear {
            // Inject the coordinator
            viewModel.coordinator = coordinator
        }
    }
}

// MARK: - Preview

struct ContentView_Previews: PreviewProvider {

    static var previews: some View {
        let viewModel = DashboardViewModel()
        DashboardView(viewModel: viewModel)
    }
}
